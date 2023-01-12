From: "willcohen" <willcohen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] emscripten: 3.1.17 -> 3.1.24
Date: Thu, 12 Jan 2023 17:36:06 +0000
Message-ID: <206005.rc1068413538@nixpkgs.nixlore.dev>
In-Reply-To: <206005.rc1066002721@nixpkgs.nixlore.dev>
References: <206005@nixpkgs.nixlore.dev> <206005.rc1066002721@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/206005#discussion_r1068413538
X-GitHub-Login: willcohen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/emscripten/default.nix b/pkgs/development/compilers/emscripten/default.nix
> @@ -2,31 +2,39 @@
> [...]
> +    buildPhase = ''
> +      echo no build
> +    '';
> +
> +    # Copy node_modules directly.
> +    installPhase = ''
> +      cp -r node_modules $out/
> +    '';

This actually becomes the output of the new emscripten-node-modules in nix store. I tried it using `ln -s` in #210397 but it wasn't able to create it at that level.
