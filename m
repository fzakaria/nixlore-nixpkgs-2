From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] jetbrains-toolbox: init at 1.27.3.14493
Date: Sat, 11 Mar 2023 09:51:00 +0000
Message-ID: <220541.rc1133061754@nixpkgs.nixlore.dev>
In-Reply-To: <220541.rc1132956914@nixpkgs.nixlore.dev>
References: <220541@nixpkgs.nixlore.dev> <220541.rc1132956914@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/220541#discussion_r1133061754
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/jetbrains-toolbox/default.nix b/pkgs/applications/misc/jetbrains-toolbox/default.nix
> @@ -0,0 +1,87 @@
> [...]
> +  libPath = lib.makeLibraryPath [ stdenv.cc.cc.lib glibc xorg.xcbutilkeysyms gcc zlib libsecret xorg.libXext ];
> +  extractApp = { name, src }: runCommand "${name}-extracted"
> +    {
> +      buildInputs = [ appimageTools.appimage-exec patchelf gcc libcef ];
> +    } ''
> +    appimage-exec.sh -x $out ${src}/${name}-${version}/${name}
> +    patchelf \
> +      --set-rpath "${libPath}:$out/jre/lib:/usr/lib64" \

I removed the `$out/jre/lib:/usr/lib64` part since it works without them too.
