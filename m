From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vkBasalt: init at 0.3.2.2
Date: Mon, 06 Jul 2020 06:23:01 +0000
Message-ID: <92401.rc450006049@nixpkgs.nixlore.dev>
In-Reply-To: <92401@nixpkgs.nixlore.dev>
References: <92401@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/92401#discussion_r450006049
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/graphics/vkbasalt/default.nix b/pkgs/tools/graphics/vkbasalt/default.nix
> @@ -0,0 +1,34 @@
> [...]
> +    owner = "DadSchoorse";
> +    repo = pname;
> +    rev = "v${version}";
> +    sha256 = "0kpvgcfa5zkg1wbwhbgl16awfrh4x6za9b0rmlki8bn81f0ryvja";
> +  };
> +
> +  # Currently doesn't support 32bit Vulkan games on 64bit systems
> +  # See https://github.com/KhronosGroup/Vulkan-Loader/issues/155

This will need to be absolute either way. Maybe open a PR against vkbasalt?

I am not familiar with Vulkan layers but I guess you would do something like add `${pkgsi686Linux.vkbasalt}/share` to `VK_LAYER_PATH` environment variable for 32-bit games..
