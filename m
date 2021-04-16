From: "beardhatcode" <beardhatcode@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/6] nextcloud: add option to set datadir and extensions
Date: Fri, 16 Apr 2021 15:54:09 +0000
Message-ID: <119638@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/119638
X-GitHub-Login: beardhatcode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change
I want to manage my Nextcloud extensions trough nix and move extensions out of the datadir.

This moves the data for apps managed by nix to a `nix-apps` folder

Feedback is welcome, my config is:
```nix
let  mkNCApp = pkgs.fetchNextcloudApp;
in {
        services.nextcloud = {
          enable = true;
          hostName = nextcloudSub;
          package = nc;
          webfinger = true;
          https = true;
          datadir = "/mnt/datafile";
          extraApps = {
            maps =
              mkNCApp rec {
                name = "maps";
                version = "0.1.8";
                url = "https://github.com/nextcloud/maps/releases/download/v${version}/maps-${version}.tar.gz";
                sha256 = "d7ffb425fa0f11d2c3b7cad857eca258c94d635d77663fe524a6e6bff5416c41";
              };
            calendar =
              mkNCApp rec {
                name = "calendar";
                version = "2.1.2";
                url = "https://github.com/nextcloud/calendar/releases/download/v${version}/calendar.tar.gz";
                sha256 = "rt3pPdDFnd67K5K/zlScUkEN/+fOTgbNTR6hbA2sQuc=";
              };
            tasks =
              mkNCApp rec {
                name = "tasks";
                version = "0.13.6";
                url = "https://github.com/nextcloud/tasks/releases/download/v${version}/tasks.tar.gz";
                sha256 = "mLvnvp4DFa8kdXLabvLG9n7hOHBlymmlaYjuCnc2fxE=";
              };
            contacts =
              mkNCApp rec {
                name = "contacts";
                version = "3.4.2";
                url = "https://github.com/nextcloud/contacts/releases/download/v${version}/contacts.tar.gz";
                sha256 = "y3JCbAu204uxmqugkbZm+9F8J2g7WtyCh+lmlu53+Uw=";
              };
            notes =
              mkNCApp rec {
                name = "notes";
                version = "4.0.2";
                url = "https://github.com/nextcloud/notes/releases/download/v${version}/notes.tar.gz";
                sha256 = "LxJ3J0n8Bvan5sWNvBZiD//PPuNNnmZ8rAn/Pnj4WKs=";
              };
            previewgenerator =
              mkNCApp rec {
                name = "previewgenerator";
                version = "3.1.0";
                url = "https://github.com/rullzer/previewgenerator/releases/download/v${version}/previewgenerator.tar.gz";
                sha256 = "TdDdzPPuqRqaLqZB0aq4BzX7grX6xuaAlj15/9zd63Q=";
              };

          };
          caching = {
            apcu = true;
          };
          phpOptions = {
            catch_workers_output = "yes";
            display_errors = "stderr";
            error_reporting = "E_ALL & ~E_DEPRECATED & ~E_STRICT";
            expose_php = "Off";
            "opcache.enable_cli" = "1";
            "opcache.fast_shutdown" = "1";
            "opcache.interned_strings_buffer" = "8";
            "opcache.max_accelerated_files" = "10000";
            "opcache.memory_consumption" = "128";
            "opcache.revalidate_freq" = "1";
            short_open_tag = "Off";
          };
          poolSettings = {
            pm = "dynamic";
            "pm.max_children" = "120";
            "pm.max_requests" = "500";
            "pm.max_spare_servers" = "18";
            "pm.min_spare_servers" = "6";
            "pm.start_servers" = "12";
          };
          config = {
            dbtype = "pgsql";
            dbuser = "nextcloud";
            dbhost = "/run/postgresql"; # nextcloud will add /.s.PGSQL.5432 by itself
            dbname = "nextcloud";
            adminpass = "wasabi4001isacoolpasswordbutyoushouldpickabetterone";
            adminuser = "root";
            trustedProxies = [ hostIP ];
          };
        };
}
  ```
###### Things done

- [x] Tested using sandboxing ([nix.useSandbox](https://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](https://nixos.org/nix/manual/#sec-conf-file) on non-NixOS linux)
- Built on platform(s)
   - [x] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review wip"`
- [x] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [x] Ensured that relevant documentation is up to date
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/119638
base-commit: 2a49e940a2a299058d2c0b1378c14f8df1717860
