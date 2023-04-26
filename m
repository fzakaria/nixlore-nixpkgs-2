From: "DarkOnion0" <DarkOnion0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] appflowy: 0.1.2 -> 0.1.3
Date: Wed, 26 Apr 2023 08:00:39 +0000
Message-ID: <228195.rc1177491902@nixpkgs.nixlore.dev>
In-Reply-To: <228195.rc1177120257@nixpkgs.nixlore.dev>
References: <228195@nixpkgs.nixlore.dev> <228195.rc1177120257@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/228195#discussion_r1177491902
X-GitHub-Login: DarkOnion0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/office/appflowy/default.nix b/pkgs/applications/office/appflowy/default.nix
> @@ -39,7 +39,7 @@ stdenv.mkDerivation rec {
>    installPhase = ''
>      runHook preInstall
>  
> -    cd AppFlowy/
> +    cd AppFlowy_x86_64-unknown-linux-gnu_ubuntu-20.04/AppFlowy/

Thanks for the reminder about changing the hash, but after changing it, I got the error message about multiple files/folders being in the archive root. To fix that, I added `stripRoot = false;` again.
