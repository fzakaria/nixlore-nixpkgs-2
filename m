From: "Synthetica9" <Synthetica9@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sway: remove swaybg from path
Date: Mon, 18 Jan 2021 16:09:46 +0000
Message-ID: <109647.rc559670886@nixpkgs.nixlore.dev>
In-Reply-To: <109647.rc559656122@nixpkgs.nixlore.dev>
References: <109647@nixpkgs.nixlore.dev> <109647.rc559656122@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/109647#discussion_r559670886
X-GitHub-Login: Synthetica9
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

I agree that this is already a common pattern, I don't really see what would go wrong in this case. I do see a patch going wrong when there's an instance of "swaybg" that we _should_ patch but that doesn't get caught by the original patch.
