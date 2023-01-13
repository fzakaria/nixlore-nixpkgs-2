From: "Flakebi" <Flakebi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vulkan-cts: init at 1.3.4.1
Date: Fri, 13 Jan 2023 10:36:18 +0000
Message-ID: <202854.rc1069222084@nixpkgs.nixlore.dev>
In-Reply-To: <202854.rc1052508802@nixpkgs.nixlore.dev>
References: <202854@nixpkgs.nixlore.dev> <202854.rc1052508802@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/202854#discussion_r1069222084
X-GitHub-Login: Flakebi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/graphics/vulkan-cts/default.nix b/pkgs/tools/graphics/vulkan-cts/default.nix
> @@ -0,0 +1,143 @@
> [...]
> +    wrapProgram $out/bin/deqp-vk \
> +      --add-flags '--deqp-vk-library-path=${vulkan-loader}/lib/libvulkan.so' \
> +      --add-flags "--deqp-archive-dir=$out/archive-dir"
> +  '';
> +
> +  meta = with lib; {
> +    description = "Khronos Vulkan Conformance Tests";
> +    homepage = "https://github.com/KhronosGroup/VK-GL-CTS/blob/main/external/vulkancts/README.md";

I think the readme in the subpath is more correct.
The main repository readme is about deqp, vulkan-cts is a subproject of that repository.
The only thing the main readme says is link to the readme in the subdirectory.

> This repository includes Khronos Vulkan CTS under external/vulkancts directory. For more information see [Vulkan CTS README](https://github.com/KhronosGroup/VK-GL-CTS/blob/main/external/vulkancts/README.md).
