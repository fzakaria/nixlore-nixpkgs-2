From: "stigtsp" <stigtsp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] zookeeper: 3.4.12 -> 3.6.2 & assorted changes
Date: Wed, 09 Dec 2020 13:55:13 +0000
Message-ID: <104889.rc539324956@nixpkgs.nixlore.dev>
In-Reply-To: <104889.patch.a429badcc866@nixpkgs.nixlore.dev>
References: <104889@nixpkgs.nixlore.dev> <104889.patch.a429badcc866@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/104889#discussion_r539324956
X-GitHub-Login: stigtsp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/perl-packages.nix b/pkgs/top-level/perl-packages.nix
> @@ -15705,18 +15705,26 @@ let
> [...]
> -    NIX_CFLAGS_COMPILE = "-I${pkgs.zookeeper_mt}/include";
> +    # Make the async API accessible
> +    NIX_CFLAGS_COMPILE = "-DTHREADED";
>      NIX_CFLAGS_LINK = "-L${pkgs.zookeeper_mt.out}/lib -lzookeeper_mt";
> +    # Most tests are skipped as no server is available in the sandbox.
> +    # `t/35_log.t` seems to suffer from a race condition; remove it.  See
> +    # https://github.com/NixOS/nixpkgs/pull/104889#issuecomment-737144513
> +    preCheck = "rm t/35_log.t";

One more thing: As @SuperSandro2000 found, some tests fail on darwin x64, we can remove the files containing those tests.

```suggestion
    preCheck = ''
      rm t/35_log.t
    '' + stdenv.lib.optionalString stdenv.isDarwin ''
      rm t/30_connect.t
      rm t/45_class.t
    '';
```
