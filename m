From: "IvarWithoutBones" <IvarWithoutBones@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] {waifu2x,realcugan}-ncnn-vulkan: init at 20220419 and 20220318
Date: Fri, 28 Oct 2022 10:46:30 +0000
Message-ID: <182551.rc1007927439@nixpkgs.nixlore.dev>
In-Reply-To: <182551.rc1004678811@nixpkgs.nixlore.dev>
References: <182551@nixpkgs.nixlore.dev> <182551.rc1004678811@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/182551#discussion_r1007927439
X-GitHub-Login: IvarWithoutBones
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

This does seem like a cleaner solution, although I'd vouch for using `substituteInPlace` over `sed` seeing how this is a simple find-and-replace. It is a lot more readable.
