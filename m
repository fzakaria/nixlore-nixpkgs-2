From: "coltfred" <coltfred@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] jna: add macos platforms
Date: Wed, 13 Sep 2023 19:09:08 +0000
Message-ID: <255007.c1718172099@nixpkgs.nixlore.dev>
In-Reply-To: <255007@nixpkgs.nixlore.dev>
References: <255007@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/255007#issuecomment-1718172099
X-GitHub-Login: coltfred
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

If anyone comes across this before it's merged. For use in a devShell flake we added the following to the let bindings for the output:
```nix
        jna = pkgs.jna.overrideAttrs (finalAttrs: previousAttrs: {
          meta = previousAttrs.meta // {
            platforms = previousAttrs.meta.platforms ++ [ "x86_64-darwin" "aarch64-darwin" ];
          };
        });
```

and then added
```
jna
```

to the buildInputs.
