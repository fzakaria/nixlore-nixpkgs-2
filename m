From: "afh" <afh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Add LTS version of GnuPG and update libgcrypt to latest LTS version
Date: Sun, 16 Apr 2023 05:28:14 +0000
Message-ID: <226006.rc1167716573@nixpkgs.nixlore.dev>
In-Reply-To: <226006.rc1167674229@nixpkgs.nixlore.dev>
References: <226006@nixpkgs.nixlore.dev> <226006.rc1167674229@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/226006#discussion_r1167716573
X-GitHub-Login: afh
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

I think this is a remnant of the proposal to have a `common.nix` used by `22.nix` and `24.nix`. Since the preference is avoid `common.nix` it makes sense to inline this as you are suggesting below 👍
