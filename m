From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] jetbrains-toolbox: init at 1.27.3.14493
Date: Fri, 10 Mar 2023 23:04:07 +0000
Message-ID: <220541.rc1132956843@nixpkgs.nixlore.dev>
In-Reply-To: <220541.patch.26bd3c74acdc@nixpkgs.nixlore.dev>
References: <220541@nixpkgs.nixlore.dev> <220541.patch.26bd3c74acdc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/220541#discussion_r1132956843
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/jetbrains-toolbox/default.nix b/pkgs/applications/misc/jetbrains-toolbox/default.nix
> @@ -0,0 +1,87 @@
> [...]
> +      buildInputs = [ appimageTools.appimage-exec patchelf gcc libcef ];
> +    } ''
> +    appimage-exec.sh -x $out ${src}/${name}-${version}/${name}
> +    patchelf \
> +      --set-rpath "${libPath}:$out/jre/lib:/usr/lib64" \
> +      --set-interpreter ${glibc}/lib64/ld-linux-x86-64.so.2 \
> +      $out/jetbrains-toolbox
> +    patchelf --set-interpreter ${glibc}/lib64/ld-linux-x86-64.so.2 $out/glibcversion

please see how that is usually done
https://github.com/NixOS/nixpkgs/blob/0af84dc3af38e385fb28ebe16e572087a374e0e7/pkgs/applications/audio/bitwig-studio/bitwig-studio3.nix#L56
