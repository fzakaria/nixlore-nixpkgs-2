From: "0xnook" <0xnook@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] framesh: init at 0.5.0-beta.20
Date: Thu, 23 Jun 2022 16:10:47 +0000
Message-ID: <175379.rc905218842@nixpkgs.nixlore.dev>
In-Reply-To: <175379.rc905207307@nixpkgs.nixlore.dev>
References: <175379@nixpkgs.nixlore.dev> <175379.rc905207307@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/175379#discussion_r905218842
X-GitHub-Login: 0xnook
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/blockchains/framesh/default.nix b/pkgs/applications/blockchains/framesh/default.nix
> @@ -0,0 +1,38 @@
> [...]
> +  name = "${pname}-${version}";
> +  src = fetchurl {
> +    url = "https://github.com/floating/frame/releases/download/v${version}/Frame-${version}.AppImage";
> +    sha256 = "sha256-/mmVnUnJVfoKfXMN2zPlo+lsUninCNuENmVA2x8dDEY=";
> +  };
> +
> +  appimageContents = appimageTools.extractType2 {
> +    inherit name src;

``appimageTools.extractType2 {} `` requires either name or pname and version.
