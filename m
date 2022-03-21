From: "schmittlauch" <schmittlauch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] [staging] pulseaudio: 14.2 -> 15.0, switch to meson, enable tests
Date: Mon, 21 Mar 2022 01:10:36 +0000
Message-ID: <160097.rc830704661@nixpkgs.nixlore.dev>
In-Reply-To: <160097.patch.86b38e1ea4c4@nixpkgs.nixlore.dev>
References: <160097@nixpkgs.nixlore.dev> <160097.patch.86b38e1ea4c4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/160097#discussion_r830704661
X-GitHub-Login: schmittlauch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/pulseaudio/default.nix b/pkgs/servers/pulseaudio/default.nix
> @@ -31,23 +35,27 @@
> [...]
>    src = fetchurl {
>      url = "http://freedesktop.org/software/pulseaudio/releases/pulseaudio-${version}.tar.xz";
> -    sha256 = "sha256-ddP3dCwa5EkEmkyIkA5FS4s1DsqoxUTzSIolYqn/ZvE=";
> +    sha256 = "sha256-pAuIejupjMJpdusRvbZhOYjxRbGQJNG2VVxqA8nLoaA=";
>    };
>  
> +  patches = [
> +    ./add-option-for-installation-sysconfdir.patch

Interestingly, this patch has been sticking around since 33784354b96055c4b4d40fc12aa88b3862b6048e from 2020 but has not been used for the main pulseaudio package so far, just for `pulseaudio-hsphfpd`.

Please add a short comment for why this patch is necessary.
