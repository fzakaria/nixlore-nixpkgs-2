From: "gebner" <gebner@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sonata: fix gsettings schemas
Date: Sun, 30 Aug 2020 09:00:00 +0000
Message-ID: <96622.rc479742880@nixpkgs.nixlore.dev>
In-Reply-To: <96622.rc479739734@nixpkgs.nixlore.dev>
References: <96622@nixpkgs.nixlore.dev> <96622.rc479739734@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/96622#discussion_r479742880
X-GitHub-Login: gebner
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

`glib` is only used for the hooks here, that's why I put it in `nativeBuildInputs`.  I had no idea what was going on.  Thanks for pointing me to #56943, adding `strictDeps` worked!
