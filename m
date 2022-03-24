From: "jansol" <jansol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Mesa-git
Date: Thu, 24 Mar 2022 23:28:02 +0000
Message-ID: <165636.c1078479340@nixpkgs.nixlore.dev>
In-Reply-To: <165636@nixpkgs.nixlore.dev>
References: <165636@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/165636#issuecomment-1078479340
X-GitHub-Login: jansol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

For individual applications you can also use the `__EGL_VENDOR_LIBRARY_FILENAMES` and `VK_ICD_FILENAMES` environment variables for GL and Vulkan applications respectively. I'm not sure if that works with the steam bubblewrap sandbox though.

The way this solution works is do the nixpkgs checkout thing and instead of building your whole system from it, just build mesa: `nix-build /path/to/checkout -A mesa.drivers` and then launch your application with `VK_ICD_FILENAMES=./result-drivers/share/vulkan/icd.d/radeon_icd.x86_64.json` or `__EGL_VENDOR_LIBRARY_FILENAMES=./result-drivers/share/glvnd/egl_vendor.d/50_mesa.json` depending on whether it uses OpenGL or Vulkan (adjust paths depending on exact driver)
