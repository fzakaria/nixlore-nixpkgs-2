From: "michaeladler" <michaeladler@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] chromium: added patch for declarative extension installation
Date: Sun, 18 Sep 2022 11:14:30 +0000
Message-ID: <188086.c1250247199@nixpkgs.nixlore.dev>
In-Reply-To: <188086@nixpkgs.nixlore.dev>
References: <188086@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/188086#issuecomment-1250247199
X-GitHub-Login: michaeladler
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi @the-argus ,

here is an excerpt from my home-manager config:

```nix
programs.chromium = with pkgs; {
      enable = true;
      extensions = [
        # Use 'Chrome extension source viewer' to download crx files from Chrome Store;
        # see https://chrome.google.com/webstore/detail/chrome-extension-source-v/jifpbeccnghkjeaalbbjmodiffmgedin
        # this is necessary because ungoogled-chromium refuses to fetch extensions from the Chrome Store
        # Notice:
        # * only crx3 is accepted
        # * only ungoogled-chromium accepts self-signed crx files; chrome requires a signature by Google (with their private key)
        #   see https://github.com/ahwayakchih/crx3#crx_required_proof_missing-chrome-and-chromium

        # to calculate the extension id, see https://github.com/Rob--W/crxviewer/issues/82
        # the extension id is calculated from the *public* key which is embedded inside the crx file
        # tl;dr: go to https://robwu.nl/crxviewer/, load the extension and check the console
        # this needs to be done *once* or whenever the private key used to sign the extension changes
        # ... or just go to https://crx-checker.appspot.com/
        #
        {
          id = "egmgbplmglbpoelpbehhpdknjkpcolah";
          crxPath = "${chromium-ublock-origin}/share/chromium-ublock-origin/chromium-ublock-origin.crx";
          version = chromium-ublock-origin.version;
        }
      ];
    };
```

If the extension you wanna use provides a crx3 file as part of its release (e.g. Github assets), then you are done. Otherwise you have to build the crx3 file yourself. For this, you need to generate a private key. I have the private key stored in my git dotfiles repo and build the crx3 using [go-crx3](https://github.com/mmadfox/go-crx3) inside a nix derivation. This is fully automated, but unfortunately it requires to store the key in the repo (which is okay locally but less ideal for CI builds).
