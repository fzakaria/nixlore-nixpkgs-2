From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] Update Vulkan, SPIR-V, glslang and shaderc
Date: Sat, 17 Oct 2020 11:06:17 +0000
Message-ID: <94049.c710826365@nixpkgs.nixlore.dev>
In-Reply-To: <94049@nixpkgs.nixlore.dev>
References: <94049@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/94049#issuecomment-710826365
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

All of these packages are a mess (I'm not sure who is to blame). How come Arch Linux doesn't need such overrides? Perhaps they do need and use

- https://github.com/archlinux/svntogit-packages/blob/packages/glslang/trunk/PKGBUILD
- https://github.com/archlinux/svntogit-packages/blob/packages/shaderc/trunk/PKGBUILD
- https://github.com/archlinux/svntogit-packages/blob/packages/spirv-tools/trunk/PKGBUILD
- https://github.com/archlinux/svntogit-community/blob/packages/spirv-headers/trunk/PKGBUILD
- https://github.com/archlinux/svntogit-packages/blob/packages/vulkan-headers/trunk/PKGBUILD

Maybe we shouldn't give to much attention to the `known_good.json` file - just because they have verified these versions work together, doesn't mean that any other combination of versions won't work. For instance Arch Linux even disables shaderc vendoring, somewhat similarly to us, but with the same glslang and spirv-tools versions as the normal packages:

https://github.com/archlinux/svntogit-packages/blob/2900077c8c054d2c9604780d3f189e889271ec6d/trunk/PKGBUILD#L18-L29

Since there are no shaderc maintainers, I'm reluctant into doing this.
