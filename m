From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] re2: fix for pkgsStatic
Date: Sat, 23 Jan 2021 12:05:17 +0000
Message-ID: <110581.rc563144737@nixpkgs.nixlore.dev>
In-Reply-To: <110581.patch.19bde4e8ab8b@nixpkgs.nixlore.dev>
References: <110581@nixpkgs.nixlore.dev> <110581.patch.19bde4e8ab8b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/110581#discussion_r563144737
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/re2/default.nix b/pkgs/development/libraries/re2/default.nix
> @@ -17,10 +17,14 @@ stdenv.mkDerivation {
> [...]
>  
> +  buildFlags = if stdenv.hostPlatform.isStatic then [ "static" ] else null;
> +
>    preCheck = "patchShebangs runtests";
>    doCheck = true;
>    checkTarget = "test";
>  
> +  installTargets = if stdenv.hostPlatform.isStatic then [ "static-install" ] else null;

```suggestion
  installTargets = lib.optionals stdenv.hostPlatform.isStatic [ "static-install" ];
```
