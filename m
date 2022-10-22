From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] splice.nix: start to remove xorg special casing
Date: Sat, 22 Oct 2022 05:33:29 +0000
Message-ID: <195721.rc1002359366@nixpkgs.nixlore.dev>
In-Reply-To: <195721.patch.6f3574f6f734@nixpkgs.nixlore.dev>
References: <195721@nixpkgs.nixlore.dev> <195721.patch.6f3574f6f734@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/195721#discussion_r1002359366
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/tk/generic.nix b/pkgs/development/libraries/tk/generic.nix
> @@ -40,7 +40,7 @@ tcl.mkTclDerivation {
>    nativeBuildInputs = [ pkg-config ];
>    buildInputs = lib.optional enableAqua (with darwin.apple_sdk.frameworks; [ Cocoa ]);
>  
> -  propagatedBuildInputs = [ libXft ];
> +  propagatedBuildInputs = [ xorg.libXft ];

Isn't it to be used as before? What exactly are you doing here?
