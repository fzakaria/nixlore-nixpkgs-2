From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vim_configurable: fix error of gvim when guiSupport = false
Date: Sun, 21 Jun 2020 13:24:04 +0000
Message-ID: <91150.rc443219217@nixpkgs.nixlore.dev>
In-Reply-To: <91150.patch.ffeb13fbd00a@nixpkgs.nixlore.dev>
References: <91150@nixpkgs.nixlore.dev> <91150.patch.ffeb13fbd00a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/91150#discussion_r443219217
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/vim/configurable.nix b/pkgs/applications/editors/vim/configurable.nix
> @@ -154,7 +154,11 @@ in stdenv.mkDerivation rec {
>    '' + stdenv.lib.optionalString stdenv.isLinux ''
>      patchelf --set-rpath \
>        "$(patchelf --print-rpath $out/bin/vim):${stdenv.lib.makeLibraryPath buildInputs}" \
> -      "$out"/bin/{vim,gvim}
> +      "$out"/bin/vim
> +  '' + stdenv.lib.optionalString (guiSupport != "false") ''

If gui support is enabled, the condition will be true, and then we do need to run that patchelf command.
