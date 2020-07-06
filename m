From: "kira-bruneau" <kira-bruneau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vkBasalt: init at 0.3.2.2
Date: Mon, 06 Jul 2020 12:47:23 +0000
Message-ID: <92401.rc450196031@nixpkgs.nixlore.dev>
In-Reply-To: <92401.rc450006049@nixpkgs.nixlore.dev>
References: <92401@nixpkgs.nixlore.dev> <92401.rc450006049@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/92401#discussion_r450196031
X-GitHub-Login: kira-bruneau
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

Using an absolute path by default would break multi lib compatibility on other systems, so I don't think the vkBasalt maintainer would accept the change.

It also wouldn't work to use `VK_LAYER_PATH` since the Vulkan loader does deduplication and will select the first JSON file it finds for the layer name. I suppose we can try appending the architecture to the name to workaround this.
