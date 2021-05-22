From: "pacien" <pacien@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ldgallery: fix darwin build
Date: Sat, 22 May 2021 13:28:22 +0000
Message-ID: <123226.rc637404177@nixpkgs.nixlore.dev>
In-Reply-To: <123226.rc633161021@nixpkgs.nixlore.dev>
References: <123226@nixpkgs.nixlore.dev> <123226.rc633161021@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/123226#discussion_r637404177
X-GitHub-Login: pacien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/graphics/ldgallery/viewer/default.nix b/pkgs/tools/graphics/ldgallery/viewer/default.nix
> @@ -24,6 +24,7 @@ let
>    nodePkg = nodePackages.package.override {
>      src = "${sourcePkg}/viewer";
>      postInstall = "npm run build";
> +    buildInputs = optionals stdenv.isDarwin [ darwin.apple_sdk.frameworks.CoreServices ];

This is now fixed and amended. I just needed to inherit `CoreServices` properly.
