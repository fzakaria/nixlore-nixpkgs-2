From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/28] systemd: introduce more options for a more minimal build
Date: Sat, 31 Oct 2020 22:23:25 +0000
Message-ID: <101886.rc515546891@nixpkgs.nixlore.dev>
In-Reply-To: <101886.rc515510758@nixpkgs.nixlore.dev>
References: <101886@nixpkgs.nixlore.dev> <101886.rc515510758@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/101886#discussion_r515546891
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/systemd/default.nix b/pkgs/os-specific/linux/systemd/default.nix
> @@ -1,60 +1,110 @@
> [...]
>  , withLocaled ? true
> +, withLogind ? true
> +, withMachined ? true
>  , withNetworkd ? true
> +, withNss ? true
> +, withPCRE2 ? true
> +, withPolkit ? true
> +, withRemote ? false  # has always been disabled on NixOS, upstream version appears broken anyway

I'm fine with enabling more features here, if we disable it in `systemdMinimal` and have tests ensuring its functionality :-)
