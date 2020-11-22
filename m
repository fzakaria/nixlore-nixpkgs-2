From: "snicket2100" <snicket2100@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] firejail: fixing the 'xdg-dbus-proxy' dependency
Date: Sun, 22 Nov 2020 12:36:01 +0000
Message-ID: <104487.rc528329242@nixpkgs.nixlore.dev>
In-Reply-To: <104487.rc528205005@nixpkgs.nixlore.dev>
References: <104487@nixpkgs.nixlore.dev> <104487.rc528205005@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/104487#discussion_r528329242
X-GitHub-Login: snicket2100
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/firejail/default.nix b/pkgs/os-specific/linux/firejail/default.nix
> @@ -25,6 +25,11 @@ stdenv.mkDerivation {
>      substituteInPlace etc/firejail.config --replace \
>        '# follow-symlink-as-user yes' \
>        'follow-symlink-as-user no'
> +
> +    # Fix the path to 'xdg-dbus-proxy' hardcoded in the 'common.h' file
> +    substituteInPlace src/include/common.h --replace \
> +      '/usr/bin/xdg-dbus-proxy' \
> +      '${xdg-dbus-proxy}/bin/xdg-dbus-proxy'

Thanks, fixed!
