From: "pbek" <pbek@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: playwright
Date: Thu, 27 Apr 2023 13:30:41 +0000
Message-ID: <215450.c1525701118@nixpkgs.nixlore.dev>
In-Reply-To: <215450@nixpkgs.nixlore.dev>
References: <215450@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/215450#issuecomment-1525701118
X-GitHub-Login: pbek
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Should the `playwright.browsers` part still work? I always get at:

```
error: attribute 'browsers' missing

       at /etc/nixos/hosts/gaia/configuration.nix:59:43:

           58|       makeWrapper "${playwright}/bin/playwright" "$out/bin/playwright" \
           59|         --set PLAYWRIGHT_BROWSERS_PATH "${playwright.browsers}"
             |                                           ^
           60|       '')
```

my config:

```nix
  users.users.omega = {
    packages = with pkgs; [
      playwright
      (runCommand "wrapped-playwright" { buildInputs = [ makeWrapper ]; } ''
      mkdir -p "$out/bin"
      makeWrapper "${playwright}/bin/playwright" "$out/bin/playwright" \
        --set PLAYWRIGHT_BROWSERS_PATH "${playwright.browsers}"
      '')
    ];
  };
```
