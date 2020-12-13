From: "taku0" <taku0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] firefox: wrapper updating an addon perserves addon settings
Date: Sun, 13 Dec 2020 08:22:19 +0000
Message-ID: <106000.c743972689@nixpkgs.nixlore.dev>
In-Reply-To: <106000@nixpkgs.nixlore.dev>
References: <106000@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/106000#issuecomment-743972689
X-GitHub-Login: taku0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

If add-ons are removed and reinstalled, the settings are cleared.  Is this an expected behavior?

1. Change directory to `nixpkgs`.

1. `nix-build -I nixpkgs=. -o myfirefox myfirefox.nix`
    where `myfirefox.nix` is the following file.

    ```nix
    let
      pkgs = import <nixpkgs> {};
    in
    pkgs.wrapFirefox pkgs.firefox-unwrapped {
      nixExtensions = [
        (pkgs.fetchFirefoxAddon {
          name = "ublock";
          url = "https://addons.mozilla.org/firefox/downloads/file/3679754/ublock_origin-1.31.0-an+fx.xpi";
          sha256 = "1h768ljlh3pi23l27qp961v1hd0nbj2vasgy11bmcrlqp40zgvnr";
        })
      ];
    }
    ```
2. `./myfirefox/bin/firefox -P test`
   where `test` is the test profile.

3. Open uBlock settings and check `Color-blind friendly`.

4. Close the browser.

5. Reopen the browser to see the settings are saved.

6. Close the browser.

7. Rebuild the browser with empty `nixExtensions` (not null).

8. Open the browser, ensure the uBlock is uninstalled, and then close the browser.

9. Rebuild the browser with the uBlock in `nixExtensions`.

10. Open the browser and uBlock settings.

Expected: `Color-blind friendly` is checked.
Actual: `Color-blind friendly` is not checked.
