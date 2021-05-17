From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ldgallery: fix darwin build
Date: Mon, 17 May 2021 00:19:23 +0000
Message-ID: <123226.rc633161021@nixpkgs.nixlore.dev>
In-Reply-To: <123226.patch.eb01e5193860@nixpkgs.nixlore.dev>
References: <123226@nixpkgs.nixlore.dev> <123226.patch.eb01e5193860@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/123226#discussion_r633161021
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/graphics/ldgallery/viewer/default.nix b/pkgs/tools/graphics/ldgallery/viewer/default.nix
> @@ -24,6 +24,7 @@ let
>    nodePkg = nodePackages.package.override {
>      src = "${sourcePkg}/viewer";
>      postInstall = "npm run build";
> +    buildInputs = optionals stdenv.isDarwin [ darwin.apple_sdk.frameworks.CoreServices ];

```suggestion
    buildInputs = lib.optionals stdenv.isDarwin [ CoreServices ];
```
