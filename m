From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Assemblers for 8-bit chips
Date: Sat, 11 Sep 2021 23:03:07 +0000
Message-ID: <137142.rc706701810@nixpkgs.nixlore.dev>
In-Reply-To: <137142.rc706629521@nixpkgs.nixlore.dev>
References: <137142@nixpkgs.nixlore.dev> <137142.rc706629521@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/137142#discussion_r706701810
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/atasm/default.nix b/pkgs/development/compilers/atasm/default.nix
> @@ -0,0 +1,64 @@
> [...]
> +  ];
> +
> +  buildInputs = [
> +    zlib
> +  ];
> +
> +  preBuild = ''
> +    makeFlagsArray+=(

```nix
makeFlags = [ "USEZ=\"-DZLIB_CAPABLE -I${zlib}/include\"" ]
```
or
```nix
makeFlags = [ ''USEZ="-DZLIB_CAPABLE -I${zlib}/include"'' ]
```
