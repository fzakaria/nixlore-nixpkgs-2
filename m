From: "samuela" <samuela@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cudaPackages: overhaul of how we package cuda packages
Date: Mon, 04 Apr 2022 07:22:29 +0000
Message-ID: <167016.rc841434129@nixpkgs.nixlore.dev>
In-Reply-To: <167016.rc841323861@nixpkgs.nixlore.dev>
References: <167016@nixpkgs.nixlore.dev> <167016.rc841323861@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/167016#discussion_r841434129
X-GitHub-Login: samuela
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/cuda-packages.nix b/pkgs/top-level/cuda-packages.nix
> @@ -0,0 +1,142 @@
> [...]
> +      ln -s $out/lib/libcufile.so $out/lib/libcufile.so.0
> +      addOpenGLRunpath --force-rpath {$out,$lib}/lib/lib*.so
> +      for program in $out/tools/gdsio; do
> +        isELF "$program" || continue
> +        addOpenGLRunpath "$program"
> +      done
> +
> +      # addOpenGLRunpath --force-rpath {$out}/tools/*

After poking around through some of the `autoPatchelfHook` internals, I'm not seeing any way to sneak something into their lookup table. So I guess we're stuck with # 2? Am I missing a cleaner solution... I hope?
