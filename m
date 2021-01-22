From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] elfutils: 0.180 -> 0.182, fix building under musl
Date: Fri, 22 Jan 2021 00:17:28 +0000
Message-ID: <110405.rc562282519@nixpkgs.nixlore.dev>
In-Reply-To: <110405.patch.1b6050092997@nixpkgs.nixlore.dev>
References: <110405@nixpkgs.nixlore.dev> <110405.patch.1b6050092997@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/110405#discussion_r562282519
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/misc/elfutils/default.nix b/pkgs/development/tools/misc/elfutils/default.nix
> @@ -1,34 +1,40 @@
> [...]
>    hardeningDisable = [ "format" ];
>  
>    # We need bzip2 in NativeInputs because otherwise we can't unpack the src,
>    # as the host-bzip2 will be in the path.
> -  nativeBuildInputs = [ m4 bison flex gettext bzip2 ];
> +  nativeBuildInputs = [ m4 bison flex gettext bzip2 ]
> +    ++ lib.optional stdenv.hostPlatform.isMusl 
> +        [ pkgconfig autoreconfHook ] ;

```suggestion
        [ pkg-config autoreconfHook ] ;
```
