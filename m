From: "applePrincess" <applePrincess@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] czkawka: 4.1.0 -> 5.0.1
Date: Tue, 02 Aug 2022 15:24:04 +0000
Message-ID: <183607.rc935732954@nixpkgs.nixlore.dev>
In-Reply-To: <183607.patch.7ab6ab2870d6@nixpkgs.nixlore.dev>
References: <183607@nixpkgs.nixlore.dev> <183607.patch.7ab6ab2870d6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/183607#discussion_r935732954
X-GitHub-Login: applePrincess
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/czkawka/default.nix b/pkgs/tools/misc/czkawka/default.nix
> @@ -35,7 +35,7 @@ rustPlatform.buildRustPackage rec {
>      pango
>      gdk-pixbuf
>      atk
> -    gtk3
> +    gtk4
>    ];

according to qarmin/czkawka#790
you could write 

```suggestion

  checkInputs = [
    xvfb-run
  ];

  checkPhase = ''
    runHook preCheck
    xvfb-run cargo test
    runHook postCheck
  '';

```
