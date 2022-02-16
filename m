From: "reckenrode" <reckenrode@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] MoltenVK: init at 1.1.7
Date: Wed, 16 Feb 2022 03:23:12 +0000
Message-ID: <158534.c1041056548@nixpkgs.nixlore.dev>
In-Reply-To: <158534@nixpkgs.nixlore.dev>
References: <158534@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/158534#issuecomment-1041056548
X-GitHub-Login: reckenrode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> The Vulkan-loader isn’t a build dep for vkd3d on macOS it straight used MoltenVK

The [vkd3d package][vkd3d] has vulkan-loader as a dependency in nixpkgs because it also supports building on Linux.

What I’m trying to avoid is having every single Vulkan-using package in nixpkgs need both a dependency on Vulkan-Loader and on MoltenVK to support both Linux and Darwin. Darwin isn’t a tier 1 platform in nixpkgs, and requiring more work to support it means there’s a chance something that could build on Darwin “for free” won’t, and the package will be marked as Linux-only or broken on Darwin. What the `propagatedBuildInputs` mechanism does is make that dependency available to dependent packages (normally dependencies are not propagated to dependents).

On the other hand, @Ralith is responsible for the Vulkan packages. If he’d prefer it not be done that way, I’m happy to update the patch not to propagate MoltenVK and update everything that needs it to take it as an explicit dependency instead.

@Gcenx FWIW, I opened PR #160256 to update Wine 64 in nixpkgs to work better on Darwin. Not sure how interested you are in that. It’s a bit gnarly due to how Nix goes about building things.

[vkd3d]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/misc/emulators/wine/vkd3d.nix
