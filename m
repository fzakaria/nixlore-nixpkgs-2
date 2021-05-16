From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] firebird: 2.5.7 -> 2.5.9, init 3.0.7, init 4.0.0-rc1
Date: Sun, 16 May 2021 23:57:57 +0000
Message-ID: <121546.rc633158040@nixpkgs.nixlore.dev>
In-Reply-To: <121546.patch.e33dfd47afd8@nixpkgs.nixlore.dev>
References: <121546@nixpkgs.nixlore.dev> <121546.patch.e33dfd47afd8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/121546#discussion_r633158040
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/firebird/default.nix b/pkgs/servers/firebird/default.nix
> @@ -1,91 +1,84 @@
> [...]
> -  # http://tracker.firebirdsql.org/browse/CORE-3246
> -  preConfigure = ''
> -    makeFlags="$makeFlags CPU=$NIX_BUILD_CORES"
> +  LD_LIBRARY_PATH = lib.makeLibraryPath [ icu ];
> +
> +  configureFlags = [
> +    "--with-system-editline"
> +  ] ++ (lib.optional superServer "--enable-superserver");

```suggestion
  ] ++ lib.optional superServer "--enable-superserver";
```
