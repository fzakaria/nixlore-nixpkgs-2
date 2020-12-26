From: "zeratax" <zeratax@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] WIP: matrix-registration: init 1.0.0.dev4
Date: Sat, 26 Dec 2020 18:54:37 +0000
Message-ID: <107654@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/107654
X-GitHub-Login: zeratax
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

added my python module [matrix-registration](https://github.com/ZerataX/matrix-registration/) to nixos.

Since systemd 247 is merged I tried to set secrets securely via `credentialsFile`, but I am not sure if I understand this [mechanism](https://github.com/systemd/systemd/pull/16568/).
Currently setting it will fail with:
```
matrix-registration.service: Failed to set up mount namespacing: /run/systemd/unit-root/run/credentials/matrix-registration.service: No such file or directory
matrix-registration.service: Failed at step NAMESPACE spawning /nix/store/9lbym293mblc59gfjr21ypvlcn377hgc-unit-script-matrix-registration-pre-start/bin/matrix-registration-pre-start: No such file or directory
```
As long as this setting is not set it should work.

A configuration like this
```nix
services.matrix-registration = {
  enable = true;
  settings = {
    admin_secret = "verysecuresecret";
    server_location = "http://localhost:8008";
    registration_shared_secret = config.services.matrix-registration.registration_shared_secret;
  };
  # credentialsFile = /etc/nixos/secrets;
};

services.matrix-synapse = {
  enable = true;

  database_type = "sqlite3";
  registration_shared_secret = "testsecret";

  listeners = [
    {
      port = 8008;
      bind_address = "::1";
      type = "http";
      tls = false;
      x_forwarded = true;
      resources = [
        {
          names = [ "client" "federation" ];
          compress = false;
        }
      ];
    }
  ];
};
```
should allow to create a token with:
```console
$ matrix-registration generate
DoubleWizardSky
```
and then to create an account either per webbrowser at localhost:5000/register
or per curl:
```console
curl -X POST \
     -F 'username=test' \
     -F 'password=verysecure' \
     -F 'confirm=verysecure' \
     -F 'token=DoubleWizardSki' \
     http://localhost:5000/register
```
###### Things done

- [x] Tested using sandboxing ([nix.useSandbox](https://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](https://nixos.org/nix/manual/#sec-conf-file) on non-NixOS linux)
- Built on platform(s)
   - [x] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [x] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review wip"`
- [x] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [ ] Ensured that relevant documentation is up to date
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/107654
base-commit: 6845a74d4c85e0a392ee82a829d7fc8c9ecf4f08
