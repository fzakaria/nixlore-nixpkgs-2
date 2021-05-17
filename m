From: "pacien" <pacien@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ldgallery: fix darwin build
Date: Mon, 17 May 2021 16:49:31 +0000
Message-ID: <123226.rc633696404@nixpkgs.nixlore.dev>
In-Reply-To: <123226.rc633161021@nixpkgs.nixlore.dev>
References: <123226@nixpkgs.nixlore.dev> <123226.rc633161021@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/123226#discussion_r633696404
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

Putting `CoreServices` directly as an input in the parameter attribute set results in the following error:

```
error: anonymous function at /home/kea/src/nixpkgs/pkgs/tools/graphics/ldgallery/viewer/default.nix:1:1 called without required argument 'CoreServices', at /home/kea/src/nixpkgs/lib/customisation.nix:69:16
```

I also tried putting `apple_sdk` as a parameter, but this results in the same error.
