From: "primeos" <primeos@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sway: remove swaybg from path
Date: Mon, 18 Jan 2021 15:47:11 +0000
Message-ID: <109647.rc559656122@nixpkgs.nixlore.dev>
In-Reply-To: <109647.patch.29b14dfd9bb2@nixpkgs.nixlore.dev>
References: <109647@nixpkgs.nixlore.dev> <109647.patch.29b14dfd9bb2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/109647#discussion_r559656122
X-GitHub-Login: primeos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/window-managers/sway/default.nix b/pkgs/applications/window-managers/sway/default.nix
> @@ -21,6 +21,10 @@ stdenv.mkDerivation rec {
>      ./load-configuration-from-etc.patch
>    ];
>  
> +  postPatch = ''
> +    substituteInPlace sway/config.c --replace '"swaybg"' '"${swaybg}/bin/swaybg"'

We probably want to convert this to a patch to make sure that it never accidentally breaks in the future (though such problems are unlikely in this case). But we can keep it this way for now.
