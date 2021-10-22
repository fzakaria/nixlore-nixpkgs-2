From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] miniupnpc: fix build on darwin again
Date: Fri, 22 Oct 2021 09:25:29 +0000
Message-ID: <142552.rc734380310@nixpkgs.nixlore.dev>
In-Reply-To: <142552.patch.d82c73ce17d7@nixpkgs.nixlore.dev>
References: <142552@nixpkgs.nixlore.dev> <142552.patch.d82c73ce17d7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/142552#discussion_r734380310
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/networking/miniupnpc/default.nix b/pkgs/tools/networking/miniupnpc/default.nix
> @@ -19,7 +19,7 @@ let
>  
>        makeFlags = [ "PREFIX=$(out)" "INSTALLPREFIX=$(out)" ];
>  
> -      postInstall = ''chmod +x "$out"/lib/libminiupnpc.so'';
> +      postInstall = ''chmod +x "$out"/lib/libminiupnpc.${if stdenv.isDarwin then "dylib" else "so"}'';

```suggestion
      postInstall = ''
        chmod +x "$out/lib/libminiupnpc${stdenv.hostPlatform.extensions.sharedLibrary}"
      '';
```
