From: "yu-re-ka" <yu-re-ka@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] electron: fix GSETTINGS_SCHEMAS_PATH
Date: Sat, 07 Oct 2023 20:23:24 +0000
Message-ID: <259157.rc1349570351@nixpkgs.nixlore.dev>
In-Reply-To: <259157.rc1349567215@nixpkgs.nixlore.dev>
References: <259157@nixpkgs.nixlore.dev> <259157.rc1349567215@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/259157#discussion_r1349570351
X-GitHub-Login: yu-re-ka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/electron/wrapper.nix b/pkgs/development/tools/electron/wrapper.nix
> @@ -2,16 +2,25 @@
> [...]
>  stdenv.mkDerivation {
>    pname = "electron";
>    inherit (electron-unwrapped) version;
>  
>    nativeBuildInputs = [ wrapGAppsHook makeWrapper ];
> +  buildInputs = [
> +    # needed for GSETTINGS_SCHEMAS_PATH
> +    gsettings-desktop-schemas glib gtk3 gtk4

I copied that line from chromium/default.nix
