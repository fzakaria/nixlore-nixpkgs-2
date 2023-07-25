From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] halloy: 23.1-alpha1 -> 2023.4
Date: Tue, 25 Jul 2023 08:41:47 +0000
Message-ID: <243149.rc1273202588@nixpkgs.nixlore.dev>
In-Reply-To: <243149.patch.506ac6f30189@nixpkgs.nixlore.dev>
References: <243149@nixpkgs.nixlore.dev> <243149.patch.506ac6f30189@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/243149#discussion_r1273202588
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/irc/halloy/default.nix b/pkgs/applications/networking/irc/halloy/default.nix
> @@ -57,8 +58,25 @@ rustPlatform.buildRustPackage rec {
> [...]
> +  postInstall = ''
> +    install -Dm644 assets/logo_128px.png $out/share/icons/hicolor/128x128/apps/org.squidowl.halloy.png
> +    install -Dm644 -t $out/share/applications ${desktopItem}/share/applications/*
> +  '';
> +
>    meta = with lib; {
> -    description = "IRC application";
> +    description = "IRC client written in Rust, with the Iced GUI library";

Users don't care in what language a application is written and what kind of libraries are in use.
