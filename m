From: "andrewrk" <andrewrk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zig: fix impurities for Zig compiler and Zig outputs
Date: Sat, 04 Feb 2023 00:59:26 +0000
Message-ID: <214440.rc1096425129@nixpkgs.nixlore.dev>
In-Reply-To: <214440.patch.b1232119c3e6@nixpkgs.nixlore.dev>
References: <214440@nixpkgs.nixlore.dev> <214440.patch.b1232119c3e6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/214440#discussion_r1096425129
X-GitHub-Login: andrewrk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/mepo/default.nix b/pkgs/applications/misc/mepo/default.nix
> @@ -53,7 +53,7 @@ stdenv.mkDerivation rec {
>    installPhase = ''
>      runHook preInstall
>  
> -    zig build -Drelease-safe=true -Dcpu=baseline --prefix $out install
> +    zig build -Drelease-safe=true --prefix $out install

"install" is the default build step and can therefore be omitted, having the same effect as before:

```suggestion
    zig build -Drelease-safe=true -Dcpu=baseline --prefix $out
```
