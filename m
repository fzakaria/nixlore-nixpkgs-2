From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] nixos/uwsgi: set up the default runtime directory
Date: Mon, 25 Jan 2021 13:13:52 +0000
Message-ID: <110770@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/110770
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change
Fix issue #110691

###### Things done

- [x] Tested via
  - [x] `nixosTests.uwsgi`
  - [x] `nixosTests.searx`
  - [x] `nixosTests.ihatemoney`
  - [x] running this command and checking the directory with `stat`:

        nix-build -E '(import ./nixos { configuration = { config, pkgs, ... }: { 
            services.uwsgi = {
            enable = true;
            plugins = [ "python3" ];
            instance = {
              type = "emperor";
              vassals = {
                foobar = {
                  type = "normal";
                  socket = "${config.services.uwsgi.runDir}/foobar.sock";
                };
              };
            };
          };
          users.users.root.password = "";
          }; }).vm'

- [x] Ensured that relevant documentation is up to date
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/110770
base-commit: db4cede4160f25143fd882ba92e3cc2cd5f93ae0
