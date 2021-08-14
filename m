From: "ju1m" <ju1m@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 00/73] nixos/sourcehut: updates, fixes, hardening
Date: Sat, 14 Aug 2021 11:10:28 +0000
Message-ID: <133984@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/133984
X-GitHub-Login: ju1m
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This PR is still baking a bit, but is ready for testing and reviewing.

###### Motivation for this change
Be able to install and use latest https://sr.ht/~sircmpwn/sourcehut/ .
Beware, **this is a huge change, and it may or may not cause troubles** for people using the previous NixOS module. Which was no longer functional when I started this PR (due to a wrong `--loglevel=info` passed to `celery` instead of `--loglevel INFO`).
Fixes #126090

###### Things done
- [X] Fix `update.sh` to handle Go modules.
- [X] Add a working `metasrht-manager` into `systemPackages`.
- [X] Repurpose the `services` option to only serve as selecting what (local or remote) services are displayed, and use an `enable` option for each local service of `sourcehut`.
- [X] Factorize configuration of Sourcehut services.
- [X] Type-check and describe many `settings`.
- [X] Configuring of credentials outside the Nix store.
- [X] `systemd` hardening of Sourcehut services.
- [X] Use `systemd` timers instead of `cron`.
- [X] Use a dedicated (and thus hardenable) `gitsrht-fcgiwrap.service` instead of `services.fcgiwrap`.
- [X] Manual check services of timers work as expected.
- [X] Only `metasrht.service` has access to the `stripe-secret-key` now.
- [X] Only enable `docker` when needed.
- [X] Use `mkEnableOption`.
- [X] Manual check webhooks are working as expected.
- [X] Per service `config.ini`.
- [X] Better working integration into `sshd`.
- [X] Now configuring of local `nginx`, `postfix`, `postgresql`, and `redis` is made optional.
- [X] Better nginx integration.
- [X] Fix `celery` calls by specifying `--loglevel INFO` instead of  `--loglevel=info`.
- [X] Configure `celery` to use the `eventlet` concurrent networking library.
- [X] Configure `celery` services to share a single Redis database.
- [ ] Manual testing of `buildssrht`. I don't use it, but the service and the worker both run.
- [ ] Manual testing of `dispatchsrht`. I don't use it.
- [X] Manual testing of `gitsrht`.
- [ ] Manual testing of `hgsrht`. I don't use it.
- [X] Manual testing of `hubsrht`.
- [X] Manual testing of `listssrht`.
- [X] Manual testing of `metasrht`.
- [X] Manual testing of `mansrht`.
- [ ] Manual testing of `pagessrht`. The service is running, but I don't know how I should put content in it.
- [X] Manual testing of `pastesrht`.
- [X] Manual testing of `todosrht`.
- [X] Update the `meta.doc`. But there may be more to do.
- [X] Add myself in `maintainers`.
- [ ] Add a release entry. I'm exhausted for now.

- [ ] Tested using sandboxing ([nix.useSandbox](https://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](https://nixos.org/nix/manual/#sec-conf-file) on non-NixOS linux)
- Built on platform(s)
   - [X] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all packages that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review wip"`
- [ ] Tested execution of all binary files (usually in `./result/bin/`)
- [21.11 Release Notes (or backporting 21.05 Release notes)](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#generating-2111-release-notes)
  - [ ] (Package updates) Added a release notes entry if the change is major or breaking
  - [ ] (Module updates) Added a release notes entry if the change is significant
  - [ ] (Module addition) Added a release notes entry if adding a new NixOS module
- [X] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).

Example of config:
```
{ pkgs, lib, config, ... }:
let
  inherit (config.services) sourcehut;
  inherit (config.users) users groups;
  # This `gnupg` module is from https://github.com/NixOS/nixpkgs/pull/93659
  # but use whatever secret scheme you prefer.
  inherit (config.security) gnupg;
  domain = "example.com";
in
{
services.sourcehut = {
  enable = true;
  listenAddress = "localhost";

  # Enable locally some Sourcehut services
  builds = {
    enable = true;
    enableWorker = true;
    images.nixos.unstable.x86_64 =
      let
        systemConfig = { pkgs, ... }: {
          # passwordless ssh server
          services.openssh = {
            enable = true;
            permitRootLogin = "yes";
            extraConfig = "PermitEmptyPasswords yes";
          };

          users = {
            mutableUsers = false;
            # build user
            extraUsers."build" = {
              isNormalUser = true;
              uid = 1000;
              extraGroups = [ "wheel" ];
              password = "";
            };
            users.root.password = "";
          };

          security.sudo.wheelNeedsPassword = false;
          nix.trustedUsers = [ "root" "build" ];
          documentation.nixos.enable = false;

          # builds.sr.ht-image-specific network settings
          networking = {
            hostName = "build";
            dhcpcd.enable = false;
            defaultGateway.address = "10.0.2.2";
            usePredictableInterfaceNames = false; # so that we just get eth0 and not some weird id
            interfaces."eth0".ipv4.addresses = [{
              address = "10.0.2.15";
              prefixLength = 25;
            }];
            enableIPv6 = false;
            nameservers = [
              # OpenNIC anycast
              "185.121.177.177"
              "169.239.202.202"
              # Google as a fallback :(
              "8.8.8.8"
            ];
            firewall.allowedTCPPorts = [ 22 ]; # allow ssh
          };

          environment.systemPackages = [
            pkgs.gitMinimal
            #pkgs.mercurial
            pkgs.curl
            pkgs.gnupg
          ];
        };
        qemuConfig = { pkgs, ... }: {
          imports = [ systemConfig ];
          fileSystems."/".device = "/dev/disk/by-label/nixos";
          boot.initrd.availableKernelModules = [
            "ahci"
            "ehci_pci"
            "sd_mod"
            "usb_storage"
            "usbhid"
            "virtio_balloon"
            "virtio_blk"
            "virtio_pci"
            "virtio_ring"
            "xhci_pci"
          ];
          boot.loader = {
            grub = {
              version = 2;
              device = "/dev/vda";
            };
            timeout = 0;
          };
        };
        config = (import (pkgs.path + "/nixos/lib/eval-config.nix") {
          inherit pkgs; modules = [ qemuConfig ];
          system = "x86_64-linux";
        }).config;
      in
      import (pkgs.path + "/nixos/lib/make-disk-image.nix") {
        inherit pkgs lib config;
        diskSize = 16000;
        format = "qcow2-compressed";
        contents = [
          { source = pkgs.writeText "gitconfig" ''
              [user]
                name = builds.sr.ht
                email = build@sr.ht
            '';
            target = "/home/build/.gitconfig";
            user = "build";
            group = "users";
            mode = "644";
          }
        ];
      };
  };
  #dispatch.enable = true;
  git.enable = true;
  hub.enable = true;
  lists.enable = true;
  meta.enable = true;
  man.enable = true;
  pages.enable = true;
  paste.enable = true;
  todo.enable = true;

  # Integration into local services
  postgresql.enable = true;
  postfix.enable = true;
  redis.enable = true;
  nginx.enable = true;

  settings = {
    "sr.ht" = {
      environment = "production";
      global-domain = domain;
      origin = "https://${domain}";
      owner-email = "root+srht@${domain}";
      owner-name = "Owner Name";
      site-blurb = "blurb";
      site-info = "https://${domain}";
      site-name = "Site Name";
      # nix shell nixpkgs#sourcehut.coresrht -c srht-keygen network
      network-key = gnupg.secrets."sourcehut/network-key".path;
      # nix shell nixpkgs#sourcehut.coresrht -c srht-keygen service
      service-key = gnupg.secrets."sourcehut/service-key".path;
    };

    # This is only needed for the pages.sr.ht service.
    # But may also be used to offer release storage in git.sr.ht,
    # and build artifact storage in builds.sr.ht
    objects = {
      s3-upstream = "localhost";
      s3-access-key = "12345";
      s3-secret-key = pkgs.writeText "s3-secret-key" "12345678";
    };

    # oauth-client-id of services are automatically authorized when the `metasrht-api.service` starts
    # TODO: I think it's better if oauth-client-id are different from one another.
    "builds.sr.ht" = {
      oauth-client-secret = gnupg.secrets."sourcehut/oauth-client-secret".path;
      oauth-client-id = "299db9f9c2013170";
    };
    "dispatch.sr.ht" = {
      oauth-client-secret = gnupg.secrets."sourcehut/oauth-client-secret".path;
      oauth-client-id = "299db9f9c2013170";
    };
    "hub.sr.ht" = {
      oauth-client-secret = gnupg.secrets."sourcehut/oauth-client-secret".path;
      oauth-client-id = "299db9f9c2013170";
    };
    "git.sr.ht" = {
      outgoing-domain = "http://git.${domain}";
      oauth-client-secret = gnupg.secrets."sourcehut/oauth-client-secret".path;
      oauth-client-id = "299db9f9c2013170";
    };
    "lists.sr.ht" = {
      oauth-client-secret = gnupg.secrets."sourcehut/oauth-client-secret".path;
      oauth-client-id = "299db9f9c2013170";
    };
    "lists.sr.ht::worker" = {
    };
    "man.sr.ht" = {
      oauth-client-secret = gnupg.secrets."sourcehut/oauth-client-secret".path;
      oauth-client-id = "299db9f9c2013170";
    };
    "meta.sr.ht" = {
    };
    "meta.sr.ht::settings" = {
      onboarding-redirect = "https://meta.${domain}";
      registration = true;
      # Or register users with something like:
      # metasrht-manageuser -t admin -e john@example.com john
    };
    "meta.sr.ht::api" = {
    };
    "pages.sr.ht" = {
      oauth-client-secret = gnupg.secrets."sourcehut/oauth-client-secret".path;
      oauth-client-id = "299db9f9c2013170";
      s3-bucket = "pagesbuck";
    };
    "paste.sr.ht" = {
      oauth-client-secret = gnupg.secrets."sourcehut/oauth-client-secret".path;
      oauth-client-id = "299db9f9c2013170";
    };
    "todo.sr.ht" = {
      oauth-client-secret = gnupg.secrets."sourcehut/oauth-client-secret".path;
      oauth-client-id = "299db9f9c2013170";
    };

    # nix shell nixpkgs#sourcehut.coresrht -c srht-keygen webhook
    webhooks.private-key = gnupg.secrets."sourcehut/webhook-key".path;

    mail = {
      smtp-host = "localhost";
      smtp-port = 25;
      smtp-user = null;
      smtp-password = null;
      smtp-from = "sourcehut@example.com";
      error-to = "root+sourcehut+error@example.com";
      error-from = "root+sourcehut+error@example.com";
      pgp-privkey = null;
      pgp-pubkey = null;
      pgp-key-id = null;
    };
  };
};

# Minio provides an S3 bucket, it is needed for the `pages` service
# and can be used by git.sr.ht and builds.sr.ht
# to offer release storage and build artifact storage, respectively
services.minio = {
  enable = true;
  accessKey = "12345";
  secretKey = "12345678";
  #region = "";
  browser = true;
};
environment.systemPackages = [ pkgs.minio-client ];
}
```
Note that other settings are needed for enabling and properly configuring local `nginx`, `postfix`, `postgresql`, and `redis` services, but I don't have the energy to put a minimal example here right now.

Beware that `origin=` settings are recorded into the SQL databases and not updated if you later change them (eg. by switching from HTTP to HTTPS). See for instance:
```
meta.sr.ht=# select * from user_webhook_subscription;
 id |          created           |                          url                           |           events           | user_id | token_id 
----+----------------------------+--------------------------------------------------------+----------------------------+---------+----------
  1 | 2021-08-14 01:37:05.252564 | http://git.sourcephile.wg/oauth/webhook/profile-update | profile:update             |       1 |        1
  2 | 2021-08-14 01:37:05.288726 | http://git.sourcephile.wg/webhook/notify/keys          | ssh-key:remove,ssh-key:add |       1 |        1
(2 rows)
```
Note that AFAIK those `ssh-key:remove,ssh-key:add` user webhooks will ultimately be phased out of `sourcehut` and authorized SSH public keys no longer cached into a Redis database.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/133984
base-commit: 41d4fbf65287038fcd88fce734282e522e2a6d33
