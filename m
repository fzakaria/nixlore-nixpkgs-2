From: "andir" <andir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] WIP: reintroduce the systemd lib output
Date: Tue, 06 Oct 2020 20:18:30 +0000
Message-ID: <99881.rc500570778@nixpkgs.nixlore.dev>
In-Reply-To: <99881.rc500558673@nixpkgs.nixlore.dev>
References: <99881@nixpkgs.nixlore.dev> <99881.rc500558673@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/99881#discussion_r500570778
X-GitHub-Login: andir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/systemd/default.nix b/pkgs/os-specific/linux/systemd/default.nix
> @@ -266,10 +268,39 @@ in stdenv.mkDerivation {
>  
>      # "kernel-install" shouldn't be used on NixOS.
>      find $out -name "*kernel-install*" -exec rm {} \;
> +
> +    # Keep only libudev and libsystemd in the lib output.
> +    mkdir -p $out/lib
> +    mv $lib/lib/security $lib/lib/libnss* $out/lib/

Yes, I agree. I've, in the past, often questioned what we moved to lib and what not. Eventually I think that even `lib` might not be granular enough. I could think of separating libraries for `udev`, runtime plugins (like nss) etc in their output so the closures of things that aren't really part of a NixOS system will not be present on systems that just use nixpkgs outside of NixOS.
