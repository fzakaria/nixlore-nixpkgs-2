From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] fontconfig: Stop using versioned config dirs
Date: Thu, 13 Aug 2020 21:37:26 +0000
Message-ID: <95358.rc470263421@nixpkgs.nixlore.dev>
In-Reply-To: <95358.patch.b49a76997012@nixpkgs.nixlore.dev>
References: <95358@nixpkgs.nixlore.dev> <95358.patch.b49a76997012@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/95358#discussion_r470263421
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/fontconfig/default.nix b/pkgs/development/libraries/fontconfig/default.nix
> @@ -106,32 +94,22 @@ stdenv.mkDerivation rec {
> [...]
>  
> -  # Don't try to write to /var/cache/fontconfig at install time.
> -  installFlags = [ "fc_cachedir=$(TMPDIR)/dummy" "RUN_FC_CACHE_TEST=false" ];
> +  installFlags = [
> +    # Don't try to write to /var/cache/fontconfig at install time.
> +    "fc_cachedir=$(TMPDIR)/dummy"
> +    "RUN_FC_CACHE_TEST=false"
> +    "sysconfdir=${placeholder "out"}/etc"

Do we need to set `sysconfdir` for both install and configure?
