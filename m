From: "ju1m" <ju1m@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] apparmor: try again to fix and improve
Date: Tue, 01 Dec 2020 10:20:16 +0000
Message-ID: <101071.rc533281899@nixpkgs.nixlore.dev>
In-Reply-To: <101071.rc533249672@nixpkgs.nixlore.dev>
References: <101071@nixpkgs.nixlore.dev> <101071.rc533249672@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/101071#discussion_r533281899
X-GitHub-Login: ju1m
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/apparmor/default.nix b/pkgs/os-specific/linux/apparmor/default.nix
> @@ -140,6 +153,15 @@ let
>        # aa-notify checks its name and does not work named ".aa-notify-wrapped"
>        mv $out/bin/aa-notify $out/bin/aa-notify-wrapped
>        makeWrapper ${perl}/bin/perl $out/bin/aa-notify --set PERL5LIB ${libapparmor}/${perl.libPrefix} --add-flags $out/bin/aa-notify-wrapped
> +

Indeed `aa-unconfined` can't find `netstat` nor `ss` because it completely overwrites `PATH` :facepalm: https://gitlab.com/apparmor/apparmor/-/blob/master/utils/aa-unconfined#L89
