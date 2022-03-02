From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nuclear: 0.6.6 -> 0.6.17
Date: Wed, 02 Mar 2022 21:43:48 +0000
Message-ID: <157251.rc818128559@nixpkgs.nixlore.dev>
In-Reply-To: <157251.patch.4b81d31b4e98@nixpkgs.nixlore.dev>
References: <157251@nixpkgs.nixlore.dev> <157251.patch.4b81d31b4e98@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/157251#discussion_r818128559
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/nuclear/default.nix b/pkgs/applications/audio/nuclear/default.nix
> @@ -21,7 +20,7 @@ in appimageTools.wrapType2 {
>        --replace 'Exec=AppRun' 'Exec=${pname}'
>      cp -r ${appimageContents}/usr/share/icons $out/share
>    '';
> -
> +  extraPkgs = pkgs: with pkgs; [ wrapGAppsHook ];

this won't be needed once https://github.com/NixOS/nixpkgs/pull/161739 is merged
