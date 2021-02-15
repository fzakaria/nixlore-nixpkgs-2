From: "Pacman99" <Pacman99@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] deadd-notification-center: 1.7.3 -> 2021-03-10 and service files for dbus and systemd
Date: Mon, 15 Feb 2021 19:20:47 +0000
Message-ID: <113222.rc576385651@nixpkgs.nixlore.dev>
In-Reply-To: <113222.rc576381855@nixpkgs.nixlore.dev>
References: <113222@nixpkgs.nixlore.dev> <113222.rc576381855@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/113222#discussion_r576385651
X-GitHub-Login: Pacman99
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/deadd-notification-center/default.nix b/pkgs/applications/misc/deadd-notification-center/default.nix
> @@ -34,13 +34,16 @@ stdenv.mkDerivation rec {
> [...]
>  
> -    sed "s|##PREFIX##|$out|g" $src/${pname}.service.in > \
> +    sed "s|##PREFIX##|$out|g" $src/com.ph-uhl.deadd.notification.service.in > \
>        $out/share/dbus-1/services/com.ph-uhl.deadd.notification.service
> +
> +    sed "s|##PREFIX##|$out|g" $src/${pname}.service.in > \
> +      $out/lib/systemd/${pname}.service
>    '';

Yeah that is much cleaner, thanks for the suggestion, I applied the patch.

I would still like to build from scratch, the main problem is broken dependencies in haskellPackages.
