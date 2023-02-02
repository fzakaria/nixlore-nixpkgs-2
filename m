From: "hmenke" <hmenke@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gtkcord4: 0.0.6 -> 0.0.8
Date: Thu, 02 Feb 2023 13:18:08 +0000
Message-ID: <214151.rc1094520880@nixpkgs.nixlore.dev>
In-Reply-To: <214151.rc1094490460@nixpkgs.nixlore.dev>
References: <214151@nixpkgs.nixlore.dev> <214151.rc1094490460@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/214151#discussion_r1094520880
X-GitHub-Login: hmenke
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/gtkcord4/default.nix b/pkgs/applications/audio/gtkcord4/default.nix
> @@ -38,19 +41,27 @@ buildGoModule rec {
> [...]
>      libadwaita
>    ];
>  
>    tags = lib.optionals withLibadwaita [ "libadwaita" ];
>  
>    postInstall = ''
> -    install -D -m 444 -t $out/share/applications .nix/com.github.diamondburned.gtkcord4.desktop
> +    install -D -m 444 -t $out/share/applications nix/xyz.diamondb.gtkcord4.desktop

That's due to this upstream change https://github.com/diamondburned/gtkcord4/pull/102, which was necessary for FlatHub compatibility.
