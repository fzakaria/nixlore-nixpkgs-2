From: "xworld21" <xworld21@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] texlive_latest: init at 2023.20230606
Date: Sun, 11 Jun 2023 19:40:55 +0000
Message-ID: <236382.rc1225910593@nixpkgs.nixlore.dev>
In-Reply-To: <236382.patch.ea56a0065ee1@nixpkgs.nixlore.dev>
References: <236382@nixpkgs.nixlore.dev> <236382.patch.ea56a0065ee1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/236382#discussion_r1225910593
X-GitHub-Login: xworld21
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -5003,7 +5005,8 @@ with pkgs;
>    texFunctions = callPackage ../tools/typesetting/tex/nix pkgs;
>  
>    # TeX Live; see https://nixos.org/nixpkgs/manual/#sec-language-texlive
> -  texlive = recurseIntoAttrs (callPackage ../tools/typesetting/tex/texlive { });
> +  texlive = recurseIntoAttrs (callPackage ../tools/typesetting/tex/texlive/frozen.nix { });

Picking up on the above, I believe tradition is to use `default.nix` for the stable version (thus `default.nix -> make-tex-live.nix` and `frozen.nix -> default.nix`).
