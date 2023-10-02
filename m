From: "brotherdust" <brotherdust@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Fix broken genJqSecretsReplacementSnippet for jq 1.7
Date: Mon, 02 Oct 2023 01:49:14 +0000
Message-ID: <257932.c1742299827@nixpkgs.nixlore.dev>
In-Reply-To: <257932@nixpkgs.nixlore.dev>
References: <257932@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/257932#issuecomment-1742299827
X-GitHub-Login: brotherdust
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @brotherdust how did you test this? Did you just override the gitlab package, or did you point your nixpkgs to this commit/master?
>
> Just the package won't work, you need to take nixpkgs as a whole because it's a module and not a package thats broken.
>
> Since my nixOS is flake based, i just pointed the nixpkgs input to the new thing and it worked.

@exi ,
I tested by importing `nixpkgs/master`, targeting the hash of your merge into `master`into my system flake and using it as an overlay for that specific part of the library. Here's my `/etc/nixos/flake.nix`
```
{
  description = "Flake definitions";

  inputs = {
    nixpkgs.url = "github:NixOS/nixpkgs/nixos-unstable";
    nixpkgs-master.url = "github:NixOS/nixpkgs/efd63583878b5faa2e691c11f89b442ad718b6b1";
    alejandra = {
      url = "github:kamadorueda/alejandra/3.0.0";
      inputs.nixpkgs.follows = "nixpkgs";
    };
  };

  outputs = {
    self,
    nixpkgs,
    nixpkgs-master,
    alejandra,
  } @ inputs: let
    system = "x86_64-linux";
    # Overlay definition
    myOverlay = self: super: {
      nixos =
        super.nixos
        // {
          lib =
            super.nixos.lib
            // {
              utils = nixpkgs-master.nixos.lib.utils;
            };
        };
    };
  in {
    formatter = system: nixpkgs.legacyPackages.${system}.alejandra;

    nixosConfigurations = {
      nixos-45ec = nixpkgs.lib.nixosSystem {
        modules = [
          (nixpkgs + "/nixos/modules/profiles/qemu-guest.nix")
          (nixpkgs + "/nixos/modules/profiles/headless.nix")
          ./configuration.nix
          {
            environment.systemPackages = [
              alejandra.defaultPackage.${system}
            ];
          }
          ({pkgs, ...}: {
            imports = [
              ./services/gitlab/default.nix
            ];
          })
        ];
      };
    };

    nixpkgs.overlays = [myOverlay];
  };
}
```
./services/gitlab/default.nix:
```
{
  config,
  #  pkgs,
  #  pkgs2305,
  lib,
  #  inputs,
  ...
}: let
in {
  services.gitlab = {
    enable = true;
    initialRootPasswordFile = "/var/keys/gitlab/root_password";
    databasePasswordFile = "/var/keys/gitlab/db_password";
    databaseHost = "";
    databaseName = "gitlab";
    databaseCreateLocally = false;
    https = true;
    host = "<redacted>";
    port = 443;
    user = "gitlab";
    group = "gitlab";
    smtp.enable = false;
    secrets = {
      dbFile = "/var/keys/gitlab/db";
      secretFile = "/var/keys/gitlab/secret";
      otpFile = "/var/keys/gitlab/otp";
      jwsFile = "/var/keys/gitlab/jws";
    };
  };
}
```
I run `nixos-rebuild --flake .# switch` and get this error from `gitlab-config.service`
```
building the system configuration...
trace: warning: GitLab instances created or updated between versions [15.11.0, 15.11.2] have an incorrect database schema.
        Check the upstream documentation for a workaround: https://docs.gitlab.com/ee/update/versions/gitlab_16_changes.html#undefined-column-error-upgrading-to-162-or-later
activating the configuration...
setting up /etc...
reloading user units for jolson...
setting up tmpfiles
warning: the following units failed: gitlab-config.service

● gitlab-config.service
     Loaded: loaded (/etc/systemd/system/gitlab-config.service; enabled; preset: enabled)
     Active: activating (auto-restart) (Result: exit-code) since Sun 2023-10-01 19:38:34 MDT; 53ms ago
    Process: 165203 ExecStartPre=/nix/store/rv4ggnnk8c3mb5dzp0ndjirbpdy8hn07-gitlab-pre-start-full-privileges (code=exited, status=0/SUCCESS)
    Process: 165213 ExecStart=/nix/store/nfh5j83i96wqzsf1zzbm4ls7x3hni009-gitlab-config (code=exited, status=3)
   Main PID: 165213 (code=exited, status=3)
         IP: 0B in, 0B out
        CPU: 404ms

Oct 01 19:38:34 nixos-45ec systemd[1]: Failed to start gitlab-config.service.
warning: error(s) occurred while switching to the new configuration
```
I check the log on this service with `journalctl -xeu gitlab-config.service` and get this:
```
Oct 01 19:38:37 nixos-45ec nfh5j83i96wqzsf1zzbm4ls7x3hni009-gitlab-config[165413]: mkdir -p /var/gitlab/state/home/.ssh: OK
Oct 01 19:38:37 nixos-45ec nfh5j83i96wqzsf1zzbm4ls7x3hni009-gitlab-config[165413]: chmod 700 /var/gitlab/state/home/.ssh: OK
Oct 01 19:38:37 nixos-45ec nfh5j83i96wqzsf1zzbm4ls7x3hni009-gitlab-config[165420]: jq: error: Top-level program not given (try ".")
Oct 01 19:38:37 nixos-45ec nfh5j83i96wqzsf1zzbm4ls7x3hni009-gitlab-config[165420]: jq: 1 compile error
Oct 01 19:38:37 nixos-45ec systemd[1]: gitlab-config.service: Main process exited, code=exited, status=3/NOTIMPLEMENTED
```
Which, I think, is related to this part of `gitlab.nix`. I verified this by executing each part of the generated bash script by hand.
https://github.com/NixOS/nixpkgs/blob/f5892ddac112a1e9b3612c39af1b72987ee5783a/nixos/modules/services/misc/gitlab.nix#L1374-L1381

It's possible I'm not overlaying this correctly, so I did try to override `jq-1.7` with `jq-1.6` from `nixos-23.05`.

EDIT: Anticipating a few questions here:

- Is this a new or existing install of GitLab? Completely new
- What version of Postgres? `postgres_16`
- Why are you doing a manual setup of the database? Because I want to use Postgres 16, not 14, which is the one `gitlab.nix` module wants to use if you allow the option `services.gitlab.databaseCreateLocally` to remain as default `true`.

I apologize for my ignorance and appreciate your attention and time.
