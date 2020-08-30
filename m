From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sonata: fix gsettings schemas
Date: Sun, 30 Aug 2020 08:28:56 +0000
Message-ID: <96622.rc479739734@nixpkgs.nixlore.dev>
In-Reply-To: <96622.patch.d4799959c364@nixpkgs.nixlore.dev>
References: <96622@nixpkgs.nixlore.dev> <96622.patch.d4799959c364@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/96622#discussion_r479739734
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/sonata/default.nix b/pkgs/applications/audio/sonata/default.nix
> @@ -16,7 +16,7 @@ in buildPythonApplication rec {
>  
>    disabled = !isPy3k;
>  
> -  nativeBuildInputs = [ pkgconfig gettext ];
> +  nativeBuildInputs = [ pkgconfig gettext glib ];

this should be a `buildInputs` and a setup hook `wrapGAppsHook` should never be in `buildInputs`, but rather `nativeBuildInputs`.
