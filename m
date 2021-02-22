From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] deltachat: 1.14.1 -> 1.15.1
Date: Mon, 22 Feb 2021 21:59:54 +0000
Message-ID: <114037.rc580622038@nixpkgs.nixlore.dev>
In-Reply-To: <114037.patch.2d58542cbffb@nixpkgs.nixlore.dev>
References: <114037@nixpkgs.nixlore.dev> <114037.patch.2d58542cbffb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/114037#discussion_r580622038
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/instant-messengers/deltachat-electron/default.nix b/pkgs/applications/networking/instant-messengers/deltachat-electron/default.nix
> @@ -16,6 +17,10 @@ in
>  appimageTools.wrapType2 {
>    inherit name src;
>  
> +  profile = ''
> +    export XDG_DATA_DIRS=${gsettings-desktop-schemas}/share/gsettings-schemas/${gsettings-desktop-schemas.name}:${gtk3}/share/gsettings-schemas/${gtk3.name}:$XDG_DATA_DIRS

This fixes crashes when opening file dialogs.
