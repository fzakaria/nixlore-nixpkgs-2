From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] amfora: Add desktop file
Date: Tue, 13 Oct 2020 18:12:50 +0000
Message-ID: <100294.rc504159853@nixpkgs.nixlore.dev>
In-Reply-To: <100294.rc503306279@nixpkgs.nixlore.dev>
References: <100294@nixpkgs.nixlore.dev> <100294.rc503306279@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/100294#discussion_r504159853
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/browsers/amfora/default.nix b/pkgs/applications/networking/browsers/amfora/default.nix
> @@ -13,6 +13,12 @@ buildGoModule rec {
>  
>    vendorSha256 = "10f3bh3r3jc1185r8r1ihg8rprdpl8qwg5b6wqwsda96ydkbpi2b";
>  
> +  postInstall = ''
> +    mkdir -p $out/share/applications
> +    sed -i "s:amfora:$out/bin/amfora:" amfora.desktop

I think it's a good change, incase it's not on the user's PATH, but still picked up the desktop file
