From: "mguentner" <mguentner@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] playwright: 1.27.1 -> 1.31.1
Date: Mon, 20 Feb 2023 15:28:23 +0000
Message-ID: <214939.c1437195328@nixpkgs.nixlore.dev>
In-Reply-To: <214939@nixpkgs.nixlore.dev>
References: <214939@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/214939#issuecomment-1437195328
X-GitHub-Login: mguentner
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

playwright defines all it's browsers with their revision / version in this file: https://github.com/microsoft/playwright/blob/e6f83f5b945783067d9bf5cb89cf023bc926478e/packages/playwright-core/browsers.json

The nix derivation for linux constructs a folder that mimics the one `playwright install` would create and links the browser binaries of the `nixpkgs` equivalents. Because of this, not only versions will differ (what `playwright` defines / ships and what is defined in `nixpkgs` as say `firefox`) but also the applied patches.
On darwin, the derivation does not even change the binaries for `nixpkgs` ones, does this work in current master?

The playwright project maintains several patches [here](https://github.com/microsoft/playwright/tree/main/browser_patches). It is worth exploring whether once applied to the derivation in `nixpkgs`, it will build a `firefox` that is able to work together with `playwright`.

At least in the current `nixpkgs` master, `playwright`+`firefox` is also broken. Here is a `shell.nix` in which you can run `playwright ff https://nixos.org` to reproduce it.
```nix
{ pkgs ? import <nixpkgs> {}
}:
pkgs.mkShell {
  name = "playwright-environment";
  buildInputs = [
    pkgs.playwright
  ];
  shellHook = ''
    export PLAYWRIGHT_SKIP_BROWSER_DOWNLOAD="true"
    export PLAYWRIGHT_BROWSERS_PATH="${pkgs.playwright.browsers}"
    export PLAYWRIGHT_BROWSERS_VERSION="${pkgs.playwright.version}"
  '';
}
```
For `webkit`: There does not seem to be an equivalent derivation in `nixpkgs` right now, [here](https://github.com/microsoft/playwright/blob/e6f83f5b945783067d9bf5cb89cf023bc926478e/browser_patches/webkit/pw_run.sh) are some hints how to build and start it.
