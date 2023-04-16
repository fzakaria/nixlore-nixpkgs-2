From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Add LTS version of GnuPG and update libgcrypt to latest LTS version
Date: Sun, 16 Apr 2023 13:55:53 +0000
Message-ID: <226006.rc1167929657@nixpkgs.nixlore.dev>
In-Reply-To: <226006.rc1167674229@nixpkgs.nixlore.dev>
References: <226006@nixpkgs.nixlore.dev> <226006.rc1167674229@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/226006#discussion_r1167929657
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/security/gnupg/24.nix b/pkgs/tools/security/gnupg/24.nix
> @@ -1,13 +1,17 @@
> [...]
> +, guiSupport ? stdenv.isDarwin, pinentry
>  , withTpm2Tss ? !stdenv.isDarwin && !enableMinimal, tpm2-tss
>  }:
>  
> +let
> +  pinentryBinaryPath = pinentry.binaryPath or "bin/pinentry";
> +in
> +

I'm too in favor of `common.nix` along with `default.nix` and `lts.nix` or alike BTW. I don't expect upstream to change their build system that much that and I expect the deviations between the expressions to be small.
