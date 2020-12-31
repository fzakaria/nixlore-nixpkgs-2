From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] [staging] treewide: cmake buildInputs to nativeBuildInputs, minor cleanups
Date: Thu, 31 Dec 2020 14:46:48 +0000
Message-ID: <108022.rc550497471@nixpkgs.nixlore.dev>
In-Reply-To: <108022.patch.b04fc593e7b5@nixpkgs.nixlore.dev>
References: <108022@nixpkgs.nixlore.dev> <108022.patch.b04fc593e7b5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/108022#discussion_r550497471
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/version-management/sit/default.nix b/pkgs/applications/version-management/sit/default.nix
> @@ -13,8 +13,9 @@ rustPlatform.buildRustPackage rec {
>      sha256 = "06xkhlfix0h6di6cnvc4blbj3mjy90scbh89dvywbx16wjlc79pf";
>    };
>  
> -  buildInputs = [ cmake libzip gnupg ] ++
> -    (if stdenv.isDarwin then [ libiconv CoreFoundation Security ] else []);
> +  nativeBuildInputs = [ cmake ];
> +  buildInputs = [ libzip gnupg ] ++
> +                (stdenv.lib.optionals stdenv.isDarwin [ libiconv CoreFoundation Security ]);

```suggestion
  buildInputs = [ libzip gnupg ]
    ++ (stdenv.lib.optionals stdenv.isDarwin [ libiconv CoreFoundation Security ]);
```
