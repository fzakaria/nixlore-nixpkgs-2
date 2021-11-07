From: "reckenrode" <reckenrode@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/1]_pngout:_20150319_=E2=86=92_20200115?=
Date: Sun, 07 Nov 2021 03:19:30 +0000
Message-ID: <144958.rc744195869@nixpkgs.nixlore.dev>
In-Reply-To: <144958.rc744194338@nixpkgs.nixlore.dev>
References: <144958@nixpkgs.nixlore.dev> <144958.rc744194338@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/144958#discussion_r744195869
X-GitHub-Login: reckenrode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/graphics/pngout/default.nix b/pkgs/tools/graphics/pngout/default.nix
> @@ -1,34 +1,49 @@
> [...]
> +    cp ${platform.folder}/pngout $out/bin
> +  '' + lib.optionalString stdenv.isLinux ''
> +    patchelf --set-interpreter ${stdenv.glibc.out}/lib/${platform.ld-linux} $out/bin/pngout
>    '';
>  
>    meta = {
>      description = "A tool that aggressively optimizes the sizes of PNG images";
>      license = lib.licenses.unfree;

Didn’t see the license change, but that makes sense. I’ll push an update to change the license as well.
