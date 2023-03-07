From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] dart: 2.18.4 -> 2.19.3, refactor, and add tests
Date: Tue, 07 Mar 2023 02:15:15 +0000
Message-ID: <219875.rc1127269525@nixpkgs.nixlore.dev>
In-Reply-To: <219875.patch.d8164446a474@nixpkgs.nixlore.dev>
References: <219875@nixpkgs.nixlore.dev> <219875.patch.d8164446a474@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/219875#discussion_r1127269525
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/dart/default.nix b/pkgs/development/compilers/dart/default.nix
> @@ -39,7 +40,7 @@
>  assert version != null && version != "";
>  assert sources != null && (builtins.isAttrs sources);
>  
> -stdenv.mkDerivation {
> +stdenv.mkDerivation (final: {

```suggestion
stdenv.mkDerivation (finalAttrs: {
```
