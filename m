From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] blender: wrap in separate derivation, fixes #97250
Date: Tue, 08 Sep 2020 00:35:54 +0000
Message-ID: <97388.rc484594426@nixpkgs.nixlore.dev>
In-Reply-To: <97388.patch.289ca470cb52@nixpkgs.nixlore.dev>
References: <97388@nixpkgs.nixlore.dev> <97388.patch.289ca470cb52@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/97388#discussion_r484594426
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/blender/default.nix b/pkgs/applications/misc/blender/default.nix
> @@ -8,144 +8,168 @@
> [...]
> -  # Set RUNPATH so that libcuda and libnvrtc in /run/opengl-driver(-32)/lib can be
> -  # found. See the explanation in libglvnd.
> -  postFixup = optionalString cudaSupport ''
> -    for program in $out/bin/blender $out/bin/.blender-wrapped; do
> -      isELF "$program" || continue
> -      addOpenGLRunpath "$program"
> -    done
> +  } # --python-expr is used to workaround https://developer.blender.org/T74304

This comment is outdated, can be removed.
