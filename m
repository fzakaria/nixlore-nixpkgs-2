From: "lf-" <lf-@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] haskellPackages.callCabal2nix: allow setting source filter
Date: Tue, 29 Nov 2022 07:49:55 +0000
Message-ID: <195285.c1330219885@nixpkgs.nixlore.dev>
In-Reply-To: <195285@nixpkgs.nixlore.dev>
References: <195285@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/195285#issuecomment-1330219885
X-GitHub-Login: lf-
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Circling back to this PR. It looks like you *can* actually achieve this use case by *exceedingly careful* reading of the sources of filterSource. In particular, it will not filter things that are already store paths:

https://github.com/nixos/nixpkgs/blob/962929884a5b841521faf914497f847d5f07955f/lib/sources.nix#L237-L239

```
nix-repl> n.lib.canCleanSource (builtins.path { path = toString ./lib; })
false
```

Excerpt of my code where I did this:
```nix
              pathFilter = path: type:
                prev.lib.hasSuffix ".cabal" path
                || baseNameOf path == "package.yaml"
                || builtins.any (pat: builtins.match pat path != null)
                  [
                    ".*hpack-common(/.*\.yaml)?"
                    ".*hsfixit-types(/package.yaml)?"
                    ".*hsfixit-plugin(/package.yaml)?"
                  ];
              subdir = name: hfinal.callCabal2nixWithOptions
                name
                (builtins.path { path = ./.; filter = pathFilter; })
                "--subpath=${name}"
                { };
```

However, this seems seriously evil and I still think we probably should have a named-argument version of callCabal2nixWithOptions
