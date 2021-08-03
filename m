From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] plata-theme: 0.9.8 -> 0.9.9
Date: Tue, 03 Aug 2021 18:58:11 +0000
Message-ID: <101093.rc682022103@nixpkgs.nixlore.dev>
In-Reply-To: <101093.patch.d212d1958191@nixpkgs.nixlore.dev>
References: <101093@nixpkgs.nixlore.dev> <101093.patch.d212d1958191@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/101093#discussion_r682022103
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/data/themes/plata/default.nix b/pkgs/data/themes/plata/default.nix
> @@ -42,13 +40,12 @@ stdenv.mkDerivation rec {
> [...]
>    ++ lib.optional telegramSupport zip;
>  
> -  buildInputs = [
> -    gdk-pixbuf
> -    librsvg
> +  # GTK2 engines must be on the system path at runtime to be loaded.
> +  propagatedUserEnvPkgs = [
> +    gtk2

afaik only gtk-engine-murrine needs to be in propagatedUserEnvPkgs, if so gtk2 should be in buildInputs
