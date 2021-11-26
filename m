From: "dasJ" <dasJ@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos-install: ask which admin account to set password for
Date: Fri, 26 Nov 2021 12:42:21 +0000
Message-ID: <124602.rc757469885@nixpkgs.nixlore.dev>
In-Reply-To: <124602.rc757427169@nixpkgs.nixlore.dev>
References: <124602@nixpkgs.nixlore.dev> <124602.rc757427169@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/124602#discussion_r757469885
X-GitHub-Login: dasJ
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/system/activation/top-level.nix b/nixos/modules/system/activation/top-level.nix
> @@ -70,6 +70,7 @@ let
>        ln -s ${config.system.build.etc}/etc $out/etc
>        ln -s ${config.system.path} $out/sw
>        ln -s "$systemd" $out/systemd
> +      ln -s ${config.system.build.users-groups-spec} $out/users-groups.json

What about `$out/sw/share/nixos/useres-groups.json`? That way it would be neatly packed in a place where I'd expect nixos-specific data. Even feels a bit FHS-ish ;)
`$out/etc` would be another alternative but I don't think it fits there entirely
