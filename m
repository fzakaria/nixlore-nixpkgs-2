From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sonata: fix gsettings schemas
Date: Sun, 30 Aug 2020 20:00:14 +0000
Message-ID: <96622.rc479809576@nixpkgs.nixlore.dev>
In-Reply-To: <96622.rc479739734@nixpkgs.nixlore.dev>
References: <96622@nixpkgs.nixlore.dev> <96622.rc479739734@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/96622#discussion_r479809576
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

@gebner That issue was for `gobject-introspection` setup-hook not being run with strictDeps. This probably worked because `gtk3` propagates `glib`. I fixed up the things I noticed in 6de4b96228e97082803ec385af140ed8a859e48c
