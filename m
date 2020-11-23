From: "r-burns" <r-burns@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] yed: unmark broken
Date: Mon, 23 Nov 2020 10:27:07 +0000
Message-ID: <104572.rc528601641@nixpkgs.nixlore.dev>
In-Reply-To: <104572.rc528407325@nixpkgs.nixlore.dev>
References: <104572@nixpkgs.nixlore.dev> <104572.rc528407325@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/104572#discussion_r528601641
X-GitHub-Login: r-burns
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/graphics/yed/default.nix b/pkgs/applications/graphics/yed/default.nix
> @@ -11,7 +11,7 @@ stdenv.mkDerivation rec {
>  
>    nativeBuildInputs = [ makeWrapper unzip wrapGAppsHook ];
>    # For wrapGAppsHook setup hook
> -  buildInputs = [ jre.gtk3 ];
> +  buildInputs = if stdenv.isDarwin then [ gtk3 ] else [ jre.gtk3 ];

Ok, I think that's fair, if other expressions will be using this in a similar way. Good to know about passthru - sounds very useful!
