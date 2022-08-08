From: "water-sucks" <water-sucks@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] lightdm-slick-greeter: init at 1.5.9
Date: Mon, 08 Aug 2022 15:23:45 +0000
Message-ID: <184409.rc940370901@nixpkgs.nixlore.dev>
In-Reply-To: <184409.rc939666893@nixpkgs.nixlore.dev>
References: <184409@nixpkgs.nixlore.dev> <184409.rc939666893@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/184409#discussion_r940370901
X-GitHub-Login: water-sucks
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/display-managers/lightdm-slick-greeter/default.nix b/pkgs/applications/display-managers/lightdm-slick-greeter/default.nix
> @@ -0,0 +1,78 @@
> [...]
> +    # the code; this patches them if they are needed.
> +    substituteInPlace src/slick-greeter.vala --replace "/usr/bin/numlockx" "${numlockx}/bin/numlockx"
> +  '';
> +
> +  configureFlags = [
> +    "--localstatedir=/var"
> +    "--sysconfdir=/etc"
> +    "--disable-indicator-services-command"

Oops, forgot to take this out. I was mostly modifying the derivation I saw from lightdm-gtk-greeter; seems to have had no effect though.
