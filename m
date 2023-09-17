From: "K900" <K900@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] heroic: 2.9.1 -> 2.9.2
Date: Sun, 17 Sep 2023 08:00:33 +0000
Message-ID: <255537.rc1328059520@nixpkgs.nixlore.dev>
In-Reply-To: <255537.patch.ae56b64b7168@nixpkgs.nixlore.dev>
References: <255537@nixpkgs.nixlore.dev> <255537.patch.ae56b64b7168@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/255537#discussion_r1328059520
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/graphics/vulkan-helper/default.nix b/pkgs/tools/graphics/vulkan-helper/default.nix
> @@ -0,0 +1,37 @@
> [...]
> +
> +  nativeBuildInputs = [
> +    addOpenGLRunpath
> +  ];
> +
> +  postFixup = ''
> +    patchelf --add-rpath ${vulkan-loader}/lib $out/bin/vulkan-helper
> +    addOpenGLRunpath $out/bin/vulkan-helper

Are you sure this is necessary? The loader alone _should_ be enough.
