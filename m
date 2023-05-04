From: "PedroHLC" <PedroHLC@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/8] [staging] vulkan-sdk: versioning
Date: Thu, 04 May 2023 12:53:54 +0000
Message-ID: <229897@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/229897
X-GitHub-Login: PedroHLC
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Description of changes

- Move all packages that have `sdk-*` tags (as seen in https://vulkan.lunarg.com/doc/sdk/1.3.243.0/linux/release_notes.html) to a `pkgs/development/vulkan` directory;
- Create a `vulkanPackages_sdk` for all these packages using the latest `sdk-*` tags;
- Make `vulkanPackages_sdk` the default source for all nixpkgs' packages;
- Allow replacing revisions, versions, and tags in a single set;
- Add `vulkanPackages_latest` for using in Yuzu, DXVK and other things that might require the non-bundled releases;
- Update `gfxreconstruct`.

This is a better approach to what @K900 have been working these last weeks (I hope). At least more error-proof.

We can have libmpv, libvlc, ffmpeg and similar using the one SDK, stabler and with fewer rebuilds. And stuff that requires the latest version using the latest version.

Remember that after Vulkan 1.3, those are all compatible between themselves, we just need that the library which will be linked is the same version of the compile header.

###### Things done

I checked that on my computer (`x86_64-linux`), rebased to nixpkgs-unstabled, the `vulkanPackages_sdk` results in the same hashes, and that `vulkanPackages_latest` builds entirely.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/229897
base-commit: 519b94e7ddc24685b8cb58c6086a122dbb938fc5
