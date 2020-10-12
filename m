From: "sikmir" <sikmir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] amfora: Add desktop file
Date: Mon, 12 Oct 2020 13:45:51 +0000
Message-ID: <100294.rc503307084@nixpkgs.nixlore.dev>
In-Reply-To: <100294.patch.aff9d6fcc766@nixpkgs.nixlore.dev>
References: <100294@nixpkgs.nixlore.dev> <100294.patch.aff9d6fcc766@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/100294#discussion_r503307084
X-GitHub-Login: sikmir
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
> +    cp amfora.desktop $out/share/applications

I would suggest:
```nix
  postInstall = ''
    install -Dm644 amfora.desktop -t $out/share/applications
  '';
```
