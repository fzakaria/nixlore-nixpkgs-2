From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] config.strictDepsByDefault: init option
Date: Wed, 27 Apr 2022 15:54:33 +0000
Message-ID: <170638.rc859969511@nixpkgs.nixlore.dev>
In-Reply-To: <170638.patch.33415135b0d1@nixpkgs.nixlore.dev>
References: <170638@nixpkgs.nixlore.dev> <170638.patch.33415135b0d1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/170638#discussion_r859969511
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/stdenv/generic/make-derivation.nix b/pkgs/stdenv/generic/make-derivation.nix
> @@ -69,7 +69,7 @@ in
>  , doInstallCheck ? config.doCheckByDefault or false
>  
>  , # TODO(@Ericson2314): Make always true and remove
> -  strictDeps ? stdenv.hostPlatform != stdenv.buildPlatform
> +  strictDeps ? (if config.strictDepsByDefault then true else stdenv.hostPlatform != stdenv.buildPlatform)

```suggestion
  strictDeps ? if config.strictDepsByDefault then true else stdenv.hostPlatform != stdenv.buildPlatform
```
