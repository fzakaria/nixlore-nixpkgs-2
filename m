From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] yed: unmark broken
Date: Sun, 22 Nov 2020 17:18:08 +0000
Message-ID: <104572.rc528365023@nixpkgs.nixlore.dev>
In-Reply-To: <104572.patch.fa9850e975db@nixpkgs.nixlore.dev>
References: <104572@nixpkgs.nixlore.dev> <104572.patch.fa9850e975db@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/104572#discussion_r528365023
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/graphics/yed/default.nix b/pkgs/applications/graphics/yed/default.nix
> @@ -11,7 +11,7 @@ stdenv.mkDerivation rec {
>  
>    nativeBuildInputs = [ makeWrapper unzip wrapGAppsHook ];
>    # For wrapGAppsHook setup hook
> -  buildInputs = [ jre.gtk3 ];
> +  buildInputs = [ jre.gtk3 or gtk3 ];

Wouldn't it be a better idea to use gtk3 on darwin and jre.gtk3 on all other platforms explicitly?
