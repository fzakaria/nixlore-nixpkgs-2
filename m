From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/17] lvm: cleanups
Date: Tue, 14 Jul 2020 08:37:34 +0000
Message-ID: <93024.rc454196400@nixpkgs.nixlore.dev>
In-Reply-To: <93024.rc454130716@nixpkgs.nixlore.dev>
References: <93024@nixpkgs.nixlore.dev> <93024.rc454130716@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/93024#discussion_r454196400
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/lvm2/default.nix b/pkgs/os-specific/linux/lvm2/default.nix
> @@ -64,30 +87,39 @@ stdenv.mkDerivation {
>  
>    doCheck = false; # requires root
>  
> +  makeFlags = stdenv.lib.optionals (udev != null) [
> +    "SYSTEMD_GENERATOR_DIR=$(out)/lib/systemd/system-generators"

I think using shell variables is preferred over placeholder:
https://discourse.nixos.org/t/what-is-the-difference-between-placeholder-out-and-out/4862/2
