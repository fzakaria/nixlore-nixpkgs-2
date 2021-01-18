From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/15] pkgs/tools/compression: cleanup of various packages
Date: Mon, 18 Jan 2021 18:54:08 +0000
Message-ID: <104849.rc559749414@nixpkgs.nixlore.dev>
In-Reply-To: <104849.patch.3fb92ca70b47@nixpkgs.nixlore.dev>
References: <104849@nixpkgs.nixlore.dev> <104849.patch.3fb92ca70b47@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/104849#discussion_r559749414
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/compression/pigz/default.nix b/pkgs/tools/compression/pigz/default.nix
> @@ -1,31 +1,27 @@
> [...]
> +    url = "https://www.zlib.net/pigz/pigz-${version}.tar.gz";
>      sha256 = "0wsgw5vwl23jrnpsvd8v3xcp5k4waw5mk0164fynjhkv58i1dy54";
>    };
>  
>    enableParallelBuilding = true;
>  
> -  buildInputs = [zlib] ++ stdenv.lib.optional stdenv.isLinux util-linux;
> +  buildInputs = [ zlib ] ++ stdenv.lib.optional stdenv.isLinux utillinux;

```suggestion
  buildInputs = [ zlib ] ++ lib.optional stdenv.isLinux utillinux;
```
