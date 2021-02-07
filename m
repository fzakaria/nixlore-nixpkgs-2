From: "wamserma" <wamserma@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] jabref: add xdg_utils to runtime deps
Date: Sun, 07 Feb 2021 13:44:10 +0000
Message-ID: <112028.rc571619519@nixpkgs.nixlore.dev>
In-Reply-To: <112028.rc570992177@nixpkgs.nixlore.dev>
References: <112028@nixpkgs.nixlore.dev> <112028.rc570992177@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/112028#discussion_r571619519
X-GitHub-Login: wamserma
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/office/jabref/default.nix b/pkgs/applications/office/jabref/default.nix
> @@ -24,6 +24,7 @@ stdenv.mkDerivation rec {
>  
>    nativeBuildInputs = [ makeWrapper wrapGAppsHook ];
>    buildInputs = [ gsettings-desktop-schemas ] ++ systemLibs;
> +  propagatedBuildInputs = [ xdg_utils ];

Hmm... wrapping PATH does not seem to have any effect for the offending call here: https://github.com/JabRef/jabref/blob/93ad49999badd69c82b052b7d28d4df2fdf24194/src/main/java/org/jabref/gui/desktop/os/Linux.java#L36

And for patching the source we first need to have it build from source...
