From: "cideM" <cideM@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] esbuild: 0.12.7 -> 0.12.9
Date: Fri, 18 Jun 2021 10:48:20 +0000
Message-ID: <127291.c863947985@nixpkgs.nixlore.dev>
In-Reply-To: <127291@nixpkgs.nixlore.dev>
References: <127291@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/127291#issuecomment-863947985
X-GitHub-Login: cideM
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@happysalada This is strange, since `esbuild` is pinned 

```
    netlify-cli =
      let
        esbuild = pkgs.esbuild.overrideAttrs (old: rec {
          version = "0.11.14";

          src = fetchFromGitHub {
            owner = "evanw";
            repo = "esbuild";
            rev = "v${version}";
            sha256 = "sha256-N7WNam0zF1t++nLVhuxXSDGV/JaFtlFhufp+etinvmM=";
          };

        });
      in
      super.netlify-cli.override {
        preRebuild = ''
          export ESBUILD_BINARY_PATH="${esbuild}/bin/esbuild"
        '';
      };
```

I think what's happening here is rather that Netlify CLI has updated their `esbuild` dependency and the rebuild of `esbuild` in Nixpkgs just triggered a rebuild of `netlify-cli`. I'll bump the dependency

EDIT: You probably know all that anyway, ha :D The TL;DR and actual answer to your question: `esbuild` dep of `netlify-cli` needs to be updated whenever Netlify requires something else. It's not directly related to the actual `esbuild` package in any way
