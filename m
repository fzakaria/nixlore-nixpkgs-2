From: "samuela" <samuela@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cudaPackages: overhaul of how we package cuda packages
Date: Mon, 04 Apr 2022 06:42:13 +0000
Message-ID: <167016.rc841408872@nixpkgs.nixlore.dev>
In-Reply-To: <167016.rc841323861@nixpkgs.nixlore.dev>
References: <167016@nixpkgs.nixlore.dev> <167016.rc841323861@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/167016#discussion_r841408872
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

Ah, yes I see what you mean. After playing around with this code more today, my main concern is figuring out how to get `autoPatchelfHook` to do something somewhat sane with `libcuda.so.1` without resorting to `autoPatchelfIgnoreMissingDeps = true;`. That flag strikes me as too dangerous, as I myself discovered here. I created a discussion on discourse: https://discourse.nixos.org/t/have-autopatchelfhook-ignore-only-some-missing-dependencies/18465?u=samuela.

Some random things off the top of my head:
* Somehow add a "custom rule" that specifies `libcuda.so.1` to `/run/opengl-driver/lib` in `autoPatchelfHook`. Not sure if autoPatchelf gives us that ability or not.
* Create a fake package containing a fake `libcuda.so.1`, and then include a second hook that patchelf find-replaces the fake path with `/run/opengl-driver/lib`.

wdyt?
