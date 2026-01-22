From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Reduce netboot image
Date: Thu, 22 Jan 2026 12:07:56 +0000
Message-ID: <171666.rc2716636608@nixpkgs.nixlore.dev>
In-Reply-To: <171666.patch.d2f0b58ffce7@nixpkgs.nixlore.dev>
References: <171666@nixpkgs.nixlore.dev> <171666.patch.d2f0b58ffce7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/171666#discussion_r2716636608
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/kbd/default.nix b/pkgs/os-specific/linux/kbd/default.nix
> @@ -73,6 +69,10 @@ stdenv.mkDerivation rec {
>      done
>    '';
>  
> +  # vlock is moved into its own output, since it depends on pam. This
> +  # reduces closure size for most use cases.
> +  outputs = [ "out" "vlock" "dev" "man" ];

Done too.
