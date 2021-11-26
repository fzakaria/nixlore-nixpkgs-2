From: "J4NV5" <J4NV5@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/73] nixos/sourcehut: updates, fixes, hardening
Date: Fri, 26 Nov 2021 20:25:03 +0000
Message-ID: <133984.c980411235@nixpkgs.nixlore.dev>
In-Reply-To: <133984@nixpkgs.nixlore.dev>
References: <133984@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/133984#issuecomment-980411235
X-GitHub-Login: J4NV5
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hello again,

I am now trying to install the services from scratch.
```
Nov 26 04:48:57 services gunicorn[1184249]: [2021-11-26 04:48:57 +0100] [1184249] [INFO] Starting gunicorn 20.1.0
Nov 26 04:48:57 services gunicorn[1184249]: [2021-11-26 04:48:57 +0100] [1184249] [INFO] Listening at: http://127.0.0.1:5000 (1184249)
Nov 26 04:48:57 services gunicorn[1184249]: [2021-11-26 04:48:57 +0100] [1184249] [INFO] Using worker: sync
Nov 26 04:48:57 services gunicorn[1184296]: [2021-11-26 04:48:57 +0100] [1184296] [INFO] Booting worker with pid: 1184296
Nov 26 04:48:59 services gunicorn[1184296]: [2021-11-26 04:48:59 +0100] [1184296] [ERROR] Exception in worker process
Nov 26 04:48:59 services gunicorn[1184296]: Traceback (most recent call last):
Nov 26 04:48:59 services gunicorn[1184296]:   File "/nix/store/1n56ps7kjlg8fcy0kfi16f6y44qxwnfi-python3-3.9.6-env/lib/python3.9/site-packages/gunicorn/arbiter.py", line 589, in spawn_worker
Nov 26 04:48:59 services gunicorn[1184296]:     worker.init_process()
Nov 26 04:48:59 services gunicorn[1184296]:   File "/nix/store/1n56ps7kjlg8fcy0kfi16f6y44qxwnfi-python3-3.9.6-env/lib/python3.9/site-packages/gunicorn/workers/base.py", line 134, in init_process
Nov 26 04:48:59 services gunicorn[1184296]:     self.load_wsgi()
Nov 26 04:48:59 services gunicorn[1184296]:   File "/nix/store/1n56ps7kjlg8fcy0kfi16f6y44qxwnfi-python3-3.9.6-env/lib/python3.9/site-packages/gunicorn/workers/base.py", line 146, in load_wsgi
Nov 26 04:48:59 services gunicorn[1184296]:     self.wsgi = self.app.wsgi()
Nov 26 04:48:59 services gunicorn[1184296]:   File "/nix/store/1n56ps7kjlg8fcy0kfi16f6y44qxwnfi-python3-3.9.6-env/lib/python3.9/site-packages/gunicorn/app/base.py", line 67, in wsgi
Nov 26 04:48:59 services gunicorn[1184296]:     self.callable = self.load()
Nov 26 04:48:59 services gunicorn[1184296]:   File "/nix/store/1n56ps7kjlg8fcy0kfi16f6y44qxwnfi-python3-3.9.6-env/lib/python3.9/site-packages/gunicorn/app/wsgiapp.py", line 58, in load
Nov 26 04:48:59 services gunicorn[1184296]:     return self.load_wsgiapp()
Nov 26 04:48:59 services gunicorn[1184296]:   File "/nix/store/1n56ps7kjlg8fcy0kfi16f6y44qxwnfi-python3-3.9.6-env/lib/python3.9/site-packages/gunicorn/app/wsgiapp.py", line 48, in load_wsgiapp
Nov 26 04:48:59 services gunicorn[1184296]:     return util.import_app(self.app_uri)
Nov 26 04:48:59 services gunicorn[1184296]:   File "/nix/store/1n56ps7kjlg8fcy0kfi16f6y44qxwnfi-python3-3.9.6-env/lib/python3.9/site-packages/gunicorn/util.py", line 359, in import_app
Nov 26 04:48:59 services gunicorn[1184296]:     mod = importlib.import_module(module)
Nov 26 04:48:59 services gunicorn[1184296]:   File "/nix/store/97w52ckcjnfiz89h3lh7zf1kysgfm2s8-python3-3.9.6/lib/python3.9/importlib/__init__.py", line 127, in import_module
Nov 26 04:48:59 services gunicorn[1184296]:     return _bootstrap._gcd_import(name[level:], package, level)
Nov 26 04:48:59 services gunicorn[1184296]:   File "<frozen importlib._bootstrap>", line 1030, in _gcd_import
Nov 26 04:48:59 services gunicorn[1184296]:   File "<frozen importlib._bootstrap>", line 1007, in _find_and_load
Nov 26 04:48:59 services gunicorn[1184296]:   File "<frozen importlib._bootstrap>", line 986, in _find_and_load_unlocked
Nov 26 04:48:59 services gunicorn[1184296]:   File "<frozen importlib._bootstrap>", line 680, in _load_unlocked
Nov 26 04:48:59 services gunicorn[1184296]:   File "<frozen importlib._bootstrap_external>", line 850, in exec_module
Nov 26 04:48:59 services gunicorn[1184296]:   File "<frozen importlib._bootstrap>", line 228, in _call_with_frames_removed
Nov 26 04:48:59 services gunicorn[1184296]:   File "/nix/store/1n56ps7kjlg8fcy0kfi16f6y44qxwnfi-python3-3.9.6-env/lib/python3.9/site-packages/metasrht/app.py", line 59, in <module>
Nov 26 04:48:59 services gunicorn[1184296]:     app = MetaApp()
Nov 26 04:48:59 services gunicorn[1184296]:   File "/nix/store/1n56ps7kjlg8fcy0kfi16f6y44qxwnfi-python3-3.9.6-env/lib/python3.9/site-packages/metasrht/app.py", line 24, in __init__
Nov 26 04:48:59 services gunicorn[1184296]:     from metasrht.blueprints.oauth2 import oauth2
Nov 26 04:48:59 services gunicorn[1184296]:   File "/nix/store/1n56ps7kjlg8fcy0kfi16f6y44qxwnfi-python3-3.9.6-env/lib/python3.9/site-packages/metasrht/blueprints/oauth2.py", line 32, in <module>
Nov 26 04:48:59 services gunicorn[1184296]:     "scopes": r.json()["scopes"],
Nov 26 04:48:59 services gunicorn[1184296]:   File "/nix/store/1n56ps7kjlg8fcy0kfi16f6y44qxwnfi-python3-3.9.6-env/lib/python3.9/site-packages/requests/models.py", line 910, in json
Nov 26 04:48:59 services gunicorn[1184296]:     return complexjson.loads(self.text, **kwargs)
Nov 26 04:48:59 services gunicorn[1184296]:   File "/nix/store/97w52ckcjnfiz89h3lh7zf1kysgfm2s8-python3-3.9.6/lib/python3.9/json/__init__.py", line 346, in loads
Nov 26 04:48:59 services gunicorn[1184296]:     return _default_decoder.decode(s)
Nov 26 04:48:59 services gunicorn[1184296]:   File "/nix/store/97w52ckcjnfiz89h3lh7zf1kysgfm2s8-python3-3.9.6/lib/python3.9/json/decoder.py", line 337, in decode
Nov 26 04:48:59 services gunicorn[1184296]:     obj, end = self.raw_decode(s, idx=_w(s, 0).end())
Nov 26 04:48:59 services gunicorn[1184296]:   File "/nix/store/97w52ckcjnfiz89h3lh7zf1kysgfm2s8-python3-3.9.6/lib/python3.9/json/decoder.py", line 355, in raw_decode
Nov 26 04:48:59 services gunicorn[1184296]:     raise JSONDecodeError("Expecting value", s, err.value) from None
Nov 26 04:48:59 services gunicorn[1184296]: json.decoder.JSONDecodeError: Expecting value: line 1 column 1 (char 0)
Nov 26 04:48:59 services gunicorn[1184296]: [2021-11-26 04:48:59 +0100] [1184296] [INFO] Worker exiting (pid: 1184296)
Nov 26 04:48:59 services gunicorn[1184296]: Discovering APIs...
Nov 26 04:48:59 services gunicorn[1184296]:   Found man.sr.ht
Nov 26 04:48:59 services gunicorn[1184249]: [2021-11-26 04:48:59 +0100] [1184249] [INFO] Shutting down: Master
Nov 26 04:48:59 services gunicorn[1184249]: [2021-11-26 04:48:59 +0100] [1184249] [INFO] Reason: Worker failed to boot.
Nov 26 04:48:59 services systemd[1]: metasrht.service: Main process exited, code=exited, status=3/NOTIMPLEMENTED
```
here's my config:
```

      services.sourcehut = {
        enable = true;
        listenAddress = "127.0.0.1";
   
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
        dispatch.enable = true;
        git.enable = true;
        hub.enable = true;
        lists.enable = true;
        meta.enable = true;
        man.enable = true;
        #pages.enable = true;
        paste.enable = true;
        todo.enable = true;
   
        # Integration into local services
        postgresql.enable = true;
        #postfix.enable = true;
        redis.enable = true;
        nginx.enable = true;
   
        settings = {
          "sr.ht" = {
            environment = "production";
            global-domain = config.networking.domain;
            origin = "https://${config.networking.domain}";
            owner-email = "janus@${config.networking.domain}";
            owner-name = "Janus";
            site-blurb = "forge";
            site-info = "https://${config.networking.domain}";
            site-name = "DF";
            # nix shell nixpkgs#sourcehut.coresrht -c srht-keygen network
            network-key = "${builtins.readFile ./secrets/sourcehut/network_key}";
            #builtins.path { path = ./secrets/sourcehut/network_key; };
            secret-key= "${builtins.readFile ./secrets/sourcehut/secret_key}";
            # nix shell nixpkgs#sourcehut.coresrht -c srht-keygen service
            service-key = "${builtins.readFile ./secrets/sourcehut/service_key}";
            private-key= "${builtins.readFile ./secrets/sourcehut/private_key}";
          };
   
          # This is only needed for the pages.sr.ht service.
          # But may also be used to offer release storage in git.sr.ht,
          # and build artifact storage in builds.sr.ht
          # objects = {
          #   s3-upstream = "localhost";
          #   s3-access-key = "12345";
          #   s3-secret-key = pkgs.writeText "s3-secret-key" "12345678";
          # };
   
          # oauth-client-id of services are automatically authorized when the `metasrht-api.service` starts
          # TODO: I think it's better if oauth-client-id are different from one another.
          "builds.sr.ht" = {
            oauth-client-secret = "${builtins.readFile ./secrets/sourcehut/builds_client_secret }";
            oauth-client-id = "${builtins.readFile ./secrets/sourcehut/builds_client_id}";
          };
          "dispatch.sr.ht" = {
            oauth-client-secret = "${builtins.readFile ./secrets/sourcehut/builds_client_secret }";
            oauth-client-id = "${builtins.readFile ./secrets/sourcehut/builds_client_id}";
          };
          "hub.sr.ht" = {
            oauth-client-secret = "${builtins.readFile ./secrets/sourcehut/code_client_secret }";
            oauth-client-id = "${builtins.readFile ./secrets/sourcehut/code_client_id}";
            outgoing-domain = "https://code.${config.networking.domain}";
            origin = "https://code.${config.networking.domain}";
          };
          "git.sr.ht" = {
            outgoing-domain = "https://git.${config.networking.domain}";
            oauth-client-secret = "${builtins.readFile ./secrets/sourcehut/git_client_secret}";
            oauth-client-id = "${builtins.readFile ./secrets/sourcehut/git_client_id}";
          };
          "lists.sr.ht" = {
            oauth-client-secret = "${builtins.readFile ./secrets/sourcehut/lists_client_secret}";
            oauth-client-id = "${builtins.readFile ./secrets/sourcehut/lists_client_id}";
          };
          "lists.sr.ht::worker" = {
          };
          "man.sr.ht" = {
            oauth-client-secret = "${builtins.readFile ./secrets/sourcehut/builds_client_secret}";
            oauth-client-id = "${builtins.readFile ./secrets/sourcehut/builds_client_id}";
          };
          "meta.sr.ht" = {
            #outgoing-domain = "https://code.${config.networking.domain}";
          };
          "meta.sr.ht::settings" = {
            onboarding-redirect = "https://meta.${config.networking.domain}";
            registration = false;
            # Or register users with something like:
            # metasrht-manageuser -t admin -e john@example.com john
          };
          "meta.sr.ht::api" = {
          };
          # "pages.sr.ht" = {
          #   oauth-client-secret = gnupg.secrets."sourcehut/oauth-client-secret".path;
          #   oauth-client-id = "299db9f9c2013170";
          #   s3-bucket = "pagesbuck";
          # };
          "paste.sr.ht" = {
            oauth-client-secret = "${builtins.readFile ./secrets/sourcehut/paste_client_secret}";
            oauth-client-id = "${builtins.readFile ./secrets/sourcehut/paste_client_id}";
          };
          "todo.sr.ht" = {
            oauth-client-secret = "${builtins.readFile ./secrets/sourcehut/builds_client_secret}";
            oauth-client-id = "${builtins.readFile ./secrets/sourcehut/builds_client_id}";
          };
          webhooks.private-key = "${builtins.readFile ./secrets/sourcehut/webhooks_private_key}";
   
          mail = {
            smtp-host = "localhost";
            smtp-port = 1025;
            smtp-user = "org@dark.fi";
            smtp-password = "${builtins.readFile ./secrets/smtp_pass}";
            smtp-from = "org@dark.fi";
            error-to = "org@dark.fi";
            error-from = "org@dark.fi";
            # pgp-privkey = null;
            # pgp-pubkey = null;
            # pgp-key-id = null;
          };
        };
      };
```
services.nginx:
```
  nginx = {
        enable = true;
        recommendedGzipSettings = true;
        recommendedOptimisation = true;
        recommendedTlsSettings = true;
        recommendedProxySettings = true;
   
        virtualHosts = {
          "${config.networking.domain}" = {
            enableACME = true;
            forceSSL = true;
            root = "/var/www/html";
          };
          "builds.${config.networking.domain}" = {
            forceSSL = true;
            enableACME = true;
          };
          "dispatch.${config.networking.domain}" = {
            forceSSL = true;
            enableACME = true;
          };
          "git.${config.networking.domain}" = {
            forceSSL = true;
            enableACME = true;
          };
          "lists.${config.networking.domain}" = {
            forceSSL = true;
            enableACME = true;
          };
          "man.${config.networking.domain}" = {
            forceSSL = true;
            enableACME = true;
          };
          "meta.${config.networking.domain}" = {
            forceSSL = true;
            enableACME = true;
          };
          "code.${config.networking.domain}" = {
            forceSSL = true;
            enableACME = true;
          };
          "hub.${config.networking.domain}" = {
            forceSSL = lib.mkForce false;
            enableACME = false;
          };
          "paste.${config.networking.domain}" = {
            forceSSL = true;
            enableACME = true;
          };
          "todo.${config.networking.domain}" = {
            forceSSL = true;
            enableACME = true;
          };
        }; # virtualhosts
      };
```
I am using the nixpkgs PR of this pull request (ie on top of the same nixpkgs base commit). I've only adjusted the secrets to take a string by switching out the `types.path` with `types.str` in the modules definitions, as seen above. That's only temporary until I work out using my secrets scheme with this module. The other adjustment I expected to be able to do is custom endpoints, eg `code.${config.networking.domain}` instead of the default `hub`, but it's not a big concern.

Any idea what the s value is supposed to be, thats missing, from this?
```
    19   │ for s in config:
    20   │     if not s.endswith(".sr.ht"):
    21   │         continue
    22   │     origin = cfg(s, "api-origin", default=get_origin(s))
    23   │     try:
    24   │         r = requests.get(f"{origin}/query/api-meta.json", timeout=5)
    25   │         if r.status_code != 200:
    26   │             continue
    27   │     except (requests.exceptions.ConnectionError, requests.exceptions.ReadTimeout):
    28   │         continue
    29   │     print(f"  Found {s}")
    30   │     access_grants.append({
    31   │         "name": s,
    32   │         "scopes": r.json()["scopes"],
    33   │     })
    34   │     service_scopes[s] = r.json()["scopes"]
    35   │ print(f"Discovered {len(access_grants)} APIs")
```
