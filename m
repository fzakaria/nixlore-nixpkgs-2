From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gimx: init at 8.0
Date: Sun, 31 Jan 2021 18:06:18 +0000
Message-ID: <111416.rc567462118@nixpkgs.nixlore.dev>
In-Reply-To: <111416.rc567430748@nixpkgs.nixlore.dev>
References: <111416@nixpkgs.nixlore.dev> <111416.rc567430748@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/111416#discussion_r567462118
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/gimx/default.nix b/pkgs/games/gimx/default.nix
> @@ -0,0 +1,70 @@
> [...]
> +      --add-flags "--nograb" --add-flags "--curses" \
> +      --add-flags "-p /dev/ttyUSB0" --add-flags "-c DS4_noff.xml"
> +  '';
> +
> +  meta = with lib; {
> +    homepage = "https://github.com/matlo/GIMX";
> +    description = "Game Input Multiplexer";
> +    license = licenses.gpl3;

The source file headers are saying `License: GPLv3`.

The project contains code (e. g., [oui.c](https://github.com/matlo/GIMX/blob/master/utils/linux/oui.c)) from BluePy which is licensed under GPLv2+. ArchLinux and Debian are using GPLv3. Looks like that the incompatibility of GPL v2 and v3 is not an issue here.
