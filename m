From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openssl: better check that withPerl=false prevents perl reference
Date: Wed, 26 Jan 2022 19:23:43 +0000
Message-ID: <156776.rc792972373@nixpkgs.nixlore.dev>
In-Reply-To: <156776.patch.366421efdb73@nixpkgs.nixlore.dev>
References: <156776@nixpkgs.nixlore.dev> <156776.patch.366421efdb73@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/156776#discussion_r792972373
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/openssl/default.nix b/pkgs/development/libraries/openssl/default.nix
> @@ -6,14 +6,9 @@
> [...]
> -, withPerl ? stdenv.hostPlatform == stdenv.buildPlatform
> +, withPerl ? true
>  }:
>  
> -assert (
> -  lib.assertMsg (!withPerl -> stdenv.hostPlatform != stdenv.buildPlatform)
> -  "withPerl should not be disabled unless cross compiling"
> -);

👍
