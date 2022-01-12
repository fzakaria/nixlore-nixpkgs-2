From: "zeorin" <zeorin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: firefox-devedition-bin app icons collide with firefox
Date: Wed, 12 Jan 2022 09:16:00 +0000
Message-ID: <93734.c1010820349@nixpkgs.nixlore.dev>
In-Reply-To: <93734@nixpkgs.nixlore.dev>
References: <93734@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/93734#issuecomment-1010820349
X-GitHub-Login: zeorin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I managed to work around this issue, this is what I came up with (in `home.packages`). I'm using the [Mozilla overlay](https://github.com/mozilla/nixpkgs-mozilla), but that shouldn't make a difference because they're using the same `wrapFirefox` function from `nixpkgs` as the versions in `nixpkgs`.
```nix
      (let
        pkg = (latest.firefox-nightly-bin.override {
          cfg.enableBrowserpass = true;
          cfg.enableTridactylNative = true;
        }).overrideAttrs (old: {
          desktopItem = makeDesktopItem {
            name = "firefox-nightly";
            exec = "firefox-nightly %U";
            icon = "firefox-nightly";
            comment = "";
            desktopName = "Firefox Nightly";
            genericName = "Web Browser";
            categories = "Network;WebBrowser;";
            mimeType = lib.concatStringsSep ";" [
              "text/html"
              "text/xml"
              "application/xhtml+xml"
              "application/vnd.mozilla.xul+xml"
              "x-scheme-handler/http"
              "x-scheme-handler/https"
              "x-scheme-handler/ftp"
            ];
          };
        });
        wrapped = pkgs.writeShellScriptBin "firefox-nightly" ''
          exec ${pkg}/bin/firefox --no-remote -P nightly "''${@}"
        '';
      in pkgs.symlinkJoin {
        name = "firefox-nightly";
        paths = [ wrapped pkg ];
      })
      (let
        pkg = (latest.firefox-beta-bin.override {
          cfg.enableBrowserpass = true;
          cfg.enableTridactylNative = true;
        }).overrideAttrs (old: {
          desktopItem = makeDesktopItem {
            name = "firefox-beta";
            exec = "firefox-beta %U";
            icon = "firefox-beta";
            comment = "";
            desktopName = "Firefox Beta";
            genericName = "Web Browser";
            categories = "Network;WebBrowser;";
            mimeType = lib.concatStringsSep ";" [
              "text/html"
              "text/xml"
              "application/xhtml+xml"
              "application/vnd.mozilla.xul+xml"
              "x-scheme-handler/http"
              "x-scheme-handler/https"
              "x-scheme-handler/ftp"
            ];
          };
        });
        wrapped = pkgs.writeShellScriptBin "firefox-beta" ''
          exec ${pkg}/bin/firefox --no-remote -P beta "''${@}"
        '';
      in pkgs.symlinkJoin {
        name = "firefox-beta";
        paths = [ wrapped pkg ];
      })
      (let
        pkg = (latest.firefox-esr-bin.override {
          cfg.enableBrowserpass = true;
          cfg.enableTridactylNative = true;
        }).overrideAttrs (old: {
          desktopItem = makeDesktopItem {
            name = "firefox-esr";
            exec = "firefox-esr %U";
            icon = "firefox";
            comment = "";
            desktopName = "Firefox ESR";
            genericName = "Web Browser";
            categories = "Network;WebBrowser;";
            mimeType = lib.concatStringsSep ";" [
              "text/html"
              "text/xml"
              "application/xhtml+xml"
              "application/vnd.mozilla.xul+xml"
              "x-scheme-handler/http"
              "x-scheme-handler/https"
              "x-scheme-handler/ftp"
            ];
          };
        });
        wrapped = pkgs.writeShellScriptBin "firefox-esr" ''
          exec ${pkg}/bin/firefox --no-remote -P esr "''${@}"
        '';
      in pkgs.symlinkJoin {
        name = "firefox-esr";
        paths = [ wrapped pkg ];
      })
```
