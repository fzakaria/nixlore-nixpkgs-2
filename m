From: "ereslibre" <ereslibre@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fastly: 3.2.4 -> 4.3.0
Date: Fri, 04 Nov 2022 13:21:57 +0000
Message-ID: <197075.rc1014014766@nixpkgs.nixlore.dev>
In-Reply-To: <197075.rc1013967835@nixpkgs.nixlore.dev>
References: <197075@nixpkgs.nixlore.dev> <197075.rc1013967835@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/197075#discussion_r1014014766
X-GitHub-Login: ereslibre
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/misc/fastly/default.nix b/pkgs/misc/fastly/default.nix
> @@ -37,7 +37,107 @@ buildGoModule rec {
> [...]
> +        [[starter-kits.javascript]]
> +        name = "Queuing / Waiting room (JS)"
> +        description = "Park your users in a virtual queue to reduce the demand on your origins during peak times."
> +        path = "https://github.com/fastly/compute-starter-kit-javascript-queue"
> +      '';
> +    };
> +  in ''
> +    cp ${cliConfigToml} ./pkg/config/config.toml

This won't build:

```
error: builder for '/nix/store/jiq4a4n1bw9746ag4ynrnsshi7gcaixq-fastly-4.2.0.drv' failed with exit code 1;
       last 8 log lines:
       > unpacking sources
       > unpacking source archive /nix/store/zdky9m26w2xpgbxr0mql1aax9wpkm3p5-source
       > source root is source
       > patching sources
       > configuring
       > building
       > Building subPackage ./cmd/fastly
       > pkg/config/config.go:316:12: pattern config.toml: cannot embed irregular file config.toml
       For full logs, run 'nix log /nix/store/jiq4a4n1bw9746ag4ynrnsshi7gcaixq-fastly-4.2.0.drv'.
```
