From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pacman: 5.2.2 -> 6.0.1
Date: Wed, 24 Aug 2022 00:42:56 +0000
Message-ID: <188038.rc953215338@nixpkgs.nixlore.dev>
In-Reply-To: <188038.patch.550c5b194773@nixpkgs.nixlore.dev>
References: <188038@nixpkgs.nixlore.dev> <188038.patch.550c5b194773@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/188038#discussion_r953215338
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/package-management/pacman/default.nix b/pkgs/tools/package-management/pacman/default.nix
> @@ -1,40 +1,86 @@
> [...]
> +    "fortify"
>    ];
>  
> -  installFlags = [ "sysconfdir=${placeholder "out"}/etc" ];
> +  postPatch = ''
> +    substituteInPlace meson.build \
> +      --replace "install_dir : SYSCONFDIR" "install_dir : '${placeholder "out"}/etc'" \
> +      --replace "join_paths(LOCALSTATEDIR, 'lib/pacman/')," "'${placeholder "out"}/var/lib/pacman/'," \

Should be `/var/lib/pacman/` without `$out`, same for the next line.
