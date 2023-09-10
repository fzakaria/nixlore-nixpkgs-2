From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] jq: 1.6 -> 1.7
Date: Sun, 10 Sep 2023 09:53:33 +0000
Message-ID: <246515.rc1320737326@nixpkgs.nixlore.dev>
In-Reply-To: <246515.patch.c95192b9962b@nixpkgs.nixlore.dev>
References: <246515@nixpkgs.nixlore.dev> <246515.patch.c95192b9962b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/246515#discussion_r1320737326
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/jq/default.nix b/pkgs/development/tools/jq/default.nix
> @@ -59,6 +56,12 @@ stdenv.mkDerivation rec {
>    # jq is linked to libjq:
>    ++ lib.optional (!stdenv.isDarwin) "LDFLAGS=-Wl,-rpath,\\\${libdir}";
>  
> +  postFixup = ''
> +    # Break the dependency cycle: $dev refers to $bin via propagated-build-outputs, and
> +    # $bin refers to $dev because of https://github.com/jqlang/jq/commit/583e4a27188a

```suggestion
    # $bin refers to $dev because of https://github.com/jqlang/jq/commit/583e4a27188a2db097dd043dd203b9c106bba100
```
