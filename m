From: "andersk" <andersk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gnomeExtensions.system-monitor: Patch for GNOME 43 compatibility
Date: Wed, 02 Nov 2022 14:49:10 +0000
Message-ID: <198351.rc1011875735@nixpkgs.nixlore.dev>
In-Reply-To: <198351.rc1011685008@nixpkgs.nixlore.dev>
References: <198351@nixpkgs.nixlore.dev> <198351.rc1011685008@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/198351#discussion_r1011875735
X-GitHub-Login: andersk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/desktops/gnome/extensions/system-monitor/default.nix b/pkgs/desktops/gnome/extensions/system-monitor/default.nix
> @@ -17,6 +17,15 @@ stdenv.mkDerivation rec {
> [...]
>  
>    patches = [
> +    # GNOME 43 compatibility
> +    (fetchpatch {
> +      url = "https://github.com/paradoxxxzero/gnome-shell-system-monitor-applet/pull/754/commits/3b3a617f78c5e9bbce0aa2864b3989335edb37b7.patch";
> +      hash = "sha256-BAD0ExQYmTg6i02Gg7jcF0vf1zp232vXRjGCn+rBYXE=";
> +    })
> +    (fetchpatch {

There is https://github.com/paradoxxxzero/gnome-shell-system-monitor-applet/pull/754.patch, but that’s only useful to us for a *merged* PR, as any update would invalidate its hash.
