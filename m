From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ja2-stracciatella 0.16.1 -> 0.17.0
Date: Fri, 16 Apr 2021 10:46:33 +0000
Message-ID: <119604.rc614744313@nixpkgs.nixlore.dev>
In-Reply-To: <119604.patch.cf8ebdc9c658@nixpkgs.nixlore.dev>
References: <119604@nixpkgs.nixlore.dev> <119604.patch.cf8ebdc9c658@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/119604#discussion_r614744313
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/ja2-stracciatella/default.nix b/pkgs/games/ja2-stracciatella/default.nix
> @@ -1,45 +1,66 @@
> [...]
> -  nativeBuildInputs = [ cmake ];
> -  buildInputs = [ SDL2 fltk boost ];
> -
> -  patches = [
> -    ./remove-rust-buildstep.patch
> -  ];
> +  nativeBuildInputs = [ cmake python ];
> +  buildInputs = [ SDL2 fltk rapidjson ] ++ lib.optionals stdenv.isDarwin (with darwin.apple_sdk.frameworks; [ Carbon Cocoa ]);

```suggestion
  buildInputs = [ SDL2 fltk rapidjson ] ++ lib.optionals stdenv.isDarwin [ Carbon Cocoa ];
```

and in top-level:
```
ja2-stracciatella = ../games/ja2-stracciatella {
  inherit (darwin.apple_sdk.frameworks) Carbon Cocoa ;
};
```
