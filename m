From: "phip1611" <phip1611@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/16] incremental builds: add derivation override functions
Date: Fri, 15 Dec 2023 11:03:57 +0000
Message-ID: <167670.rc1427848197@nixpkgs.nixlore.dev>
In-Reply-To: <167670.patch.a3e0a52de43d@nixpkgs.nixlore.dev>
References: <167670@nixpkgs.nixlore.dev> <167670.patch.a3e0a52de43d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/167670#discussion_r1427848197
X-GitHub-Login: phip1611
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/checkpoint-build.nix b/pkgs/build-support/checkpoint-build.nix
> @@ -0,0 +1,69 @@
> [...]
> +    # This way, the same derivation can be used multiple times and only changes are detected.
> +    # Additionally Removed files are handled correctly in later builds.
> +    preBuild = (old.preBuild or "") + ''
> +      mkdir -p $out/sources
> +      cp -r ./* $out/sources/
> +    '';
> +
> +    # After the build the build directory is copied again

```suggestion
    # After the build, the build directory is copied again
```
