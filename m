From: "panicgh" <panicgh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] indilib: fix udev rules
Date: Wed, 04 Oct 2023 20:36:22 +0000
Message-ID: <258667.rc1346430951@nixpkgs.nixlore.dev>
In-Reply-To: <258667.patch.f302d4820455@nixpkgs.nixlore.dev>
References: <258667@nixpkgs.nixlore.dev> <258667.patch.f302d4820455@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/258667#discussion_r1346430951
X-GitHub-Login: panicgh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/science/astronomy/indilib/default.nix b/pkgs/development/libraries/science/astronomy/indilib/default.nix
> @@ -58,6 +60,15 @@ stdenv.mkDerivation rec {
>    # Socket address collisions between tests
>    enableParallelChecking = false;
>  
> +  postFixup = lib.optionals stdenv.isLinux ''

```suggestion
  postFixup = lib.optionalString stdenv.isLinux ''
```
