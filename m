From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] harfbuzz: cross compilation
Date: Mon, 24 May 2021 04:48:25 +0000
Message-ID: <123712.rc637684912@nixpkgs.nixlore.dev>
In-Reply-To: <123712.rc637570664@nixpkgs.nixlore.dev>
References: <123712@nixpkgs.nixlore.dev> <123712.rc637570664@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/123712#discussion_r637684912
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/harfbuzz/default.nix b/pkgs/development/libraries/harfbuzz/default.nix
> @@ -58,9 +74,10 @@ stdenv.mkDerivation {
>    ];
>  
>    buildInputs = [ glib freetype cairo ] # recommended by upstream
> -    ++ lib.optionals withCoreText [ ApplicationServices CoreText ];
> +    ++ lib.optionals withCoreText [ ApplicationServices CoreText ]
> +    ++ lib.optionals (stdenv.buildPlatform == stdenv.hostPlatform) [ gobject-introspection ];

@jtojnar says let bind it rather than make it a parameter. I don't care strongly about that either way; I just want a variable to be somehow bound (let or parameter) with a descriptive name, rather than repeating the cross check which isn't inherently related to introspection.
