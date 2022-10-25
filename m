From: "icewind1991" <icewind1991@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] {waifu2x,realcugan}-ncnn-vulkan: init at 20220419 and 20220318
Date: Tue, 25 Oct 2022 16:00:45 +0000
Message-ID: <182551.rc1004678811@nixpkgs.nixlore.dev>
In-Reply-To: <182551.patch.e0828f4f9d2a@nixpkgs.nixlore.dev>
References: <182551@nixpkgs.nixlore.dev> <182551.patch.e0828f4f9d2a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/182551#discussion_r1004678811
X-GitHub-Login: icewind1991
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/graphics/waifu2x-ncnn-vulkan/default.nix b/pkgs/tools/graphics/waifu2x-ncnn-vulkan/default.nix
> @@ -0,0 +1,58 @@
> [...]
> +
> +  nativeBuildInputs = [ cmake ];
> +  buildInputs = [ vulkan-headers vulkan-loader glslang libwebp ncnn ]
> +    ++ lib.optional (!stdenv.isDarwin) libgcc;
> +
> +  installPhase = ''
> +    runHook preInstall
> +    # The models are expected to be next to the executable, so symlink the binary as to not pollute `$out/bin`.

Alternatively, you can patch where it looks for models using

```
sed -i 's|path_t model = PATHSTR("models-cunet")|path_t model = PATHSTR("'$out'/models/models-cunet")|' src/main.cpp
```

in `postPatch`
