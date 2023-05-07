From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] remmina: Use the system's cert store
Date: Sun, 07 May 2023 20:06:10 +0000
Message-ID: <229485.rc1186907313@nixpkgs.nixlore.dev>
In-Reply-To: <229485.patch.fdfe19932f5b@nixpkgs.nixlore.dev>
References: <229485@nixpkgs.nixlore.dev> <229485.patch.fdfe19932f5b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/229485#discussion_r1186907313
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/remote/remmina/default.nix b/pkgs/applications/networking/remote/remmina/default.nix
> @@ -56,6 +56,7 @@ stdenv.mkDerivation rec {
>  
>    preFixup = ''
>      gappsWrapperArgs+=(
> +      --set SSL_CERT_DIR "/etc/ssl/certs/"

Is there a use-case for overriding this without having to rebuild the derivation? If so, we can use`--set-default` instead of `--set`.
