From: "r-burns" <r-burns@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] yed: unmark broken
Date: Sun, 22 Nov 2020 21:34:28 +0000
Message-ID: <104572.rc528407962@nixpkgs.nixlore.dev>
In-Reply-To: <104572.rc528407325@nixpkgs.nixlore.dev>
References: <104572@nixpkgs.nixlore.dev> <104572.rc528407325@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/104572#discussion_r528407962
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

It's possible, but why add a passthru when it isn't even used by the darwin jre at all? Also, won't that cause a lot of rebuilds by changing the darwin jre?
