From: "freezeboy" <freezeboy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] amfora: remove unnecessary postInstall phase for darwin
Date: Wed, 13 Jan 2021 08:34:22 +0000
Message-ID: <109142.rc556344819@nixpkgs.nixlore.dev>
In-Reply-To: <109142.rc556146186@nixpkgs.nixlore.dev>
References: <109142@nixpkgs.nixlore.dev> <109142.rc556146186@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/109142#discussion_r556344819
X-GitHub-Login: freezeboy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/browsers/amfora/default.nix b/pkgs/applications/networking/browsers/amfora/default.nix
> @@ -13,7 +13,7 @@ buildGoModule rec {
>  
>    vendorSha256 = "0mkk7xxfxxp1w9890mkmag11mzxhy2zmh8v1macpyp1zmzgs21f8";
>  
> -  postInstall = ''
> +  postInstall = lib.optionString (!stdenv.isDarwin) ''

My bad .. fixing it
