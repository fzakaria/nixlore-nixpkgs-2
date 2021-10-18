From: "samueldr" <samueldr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/15] Plasma Mobile Gear: 21.05 -> 21.06 -> 21.07 -> 21.08
Date: Mon, 18 Oct 2021 20:54:17 +0000
Message-ID: <130151.rc731308930@nixpkgs.nixlore.dev>
In-Reply-To: <130151.rc731308405@nixpkgs.nixlore.dev>
References: <130151@nixpkgs.nixlore.dev> <130151.rc731308405@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/130151#discussion_r731308930
X-GitHub-Login: samueldr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/plasma-mobile/spacebar.nix b/pkgs/applications/plasma-mobile/spacebar.nix
> @@ -27,7 +29,9 @@ mkDerivation rec {
>      kirigami2
>      knotifications
>      kpeople
> +    libphonenumber
>      libqofono
> +    protobuf # Needed by libphonenumber

It technically could, but I'm not about to refactor libphonenumber, for which pretty much all uses in Nixpkgs use the same fix. I'm not even sure if protobuf is a *strict* dependency! It might just be under some instances!

I'm even leaving an obvious trace about the relationship, for future refactors. I could have very well added it without the comment. I even considered it as I knew it would attract this kind of change request.
