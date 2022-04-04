From: "samuela" <samuela@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cudaPackages: overhaul of how we package cuda packages
Date: Mon, 04 Apr 2022 02:16:27 +0000
Message-ID: <167016.rc841323660@nixpkgs.nixlore.dev>
In-Reply-To: <167016.patch.ab8a7444ba06@nixpkgs.nixlore.dev>
References: <167016@nixpkgs.nixlore.dev> <167016.patch.ab8a7444ba06@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/167016#discussion_r841323660
X-GitHub-Login: samuela
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/cuda-packages.nix b/pkgs/top-level/cuda-packages.nix
> @@ -0,0 +1,142 @@
> [...]
> +      for program in $out/tools/gdsio; do
> +        isELF "$program" || continue
> +        addOpenGLRunpath "$program"
> +      done
> +
> +      # addOpenGLRunpath --force-rpath {$out}/tools/*
> +    '';
> +    autoPatchelfIgnoreMissingDeps = true;

It would really, really be nice if `autoPatchelfHook` would allow only `libcuda.so` to be missing... I don't know if this is possible but I posted https://discourse.nixos.org/t/have-autopatchelfhook-ignore-only-some-missing-dependencies/18465 on discourse to track the question.
