From: "Mindavi" <Mindavi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tpm2-tss: fix cross-compilation, enable strictDeps
Date: Sat, 18 Sep 2021 12:33:49 +0000
Message-ID: <138303.rc711584684@nixpkgs.nixlore.dev>
In-Reply-To: <138303.rc711568739@nixpkgs.nixlore.dev>
References: <138303@nixpkgs.nixlore.dev> <138303.rc711568739@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/138303#discussion_r711584684
X-GitHub-Login: Mindavi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/tpm2-tss/default.nix b/pkgs/development/libraries/tpm2-tss/default.nix
> @@ -50,7 +54,7 @@ stdenv.mkDerivation rec {
>    '';
>  
>    configureFlags = [
> -    "--enable-unit"
> +    (lib.optionalString (stdenv.buildPlatform == stdenv.hostPlatform) "--enable-unit")
>      "--enable-integration"

Gated that as well.
