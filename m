From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libvirt: fix cross compile
Date: Tue, 13 Sep 2022 15:27:43 +0000
Message-ID: <190379.rc969778085@nixpkgs.nixlore.dev>
In-Reply-To: <190379.patch.8376aee278a4@nixpkgs.nixlore.dev>
References: <190379@nixpkgs.nixlore.dev> <190379.patch.8376aee278a4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/190379#discussion_r969778085
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/libvirt/default.nix b/pkgs/development/libraries/libvirt/default.nix
> @@ -147,14 +147,20 @@ stdenv.mkDerivation rec {
>      sed -i '/virnetdaemontest/d' tests/meson.build
>    '';
>  
> +  strictDeps = true;
> +
>    nativeBuildInputs = [
> -    meson
> +    meson # needs to be first

cmake is setting configurePhase so meson's hook doesn't set it again.

meson doesn't have to be first if `dontUseCmakeConfigure = true`
