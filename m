From: "zacharyweiss" <zacharyweiss@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Package request: BlueBubbles
Date: Sat, 03 May 2025 04:05:14 +0000
Message-ID: <236891.c2848414697@nixpkgs.nixlore.dev>
In-Reply-To: <236891@nixpkgs.nixlore.dev>
References: <236891@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/236891#issuecomment-2848414697
X-GitHub-Login: zacharyweiss
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Appreciate the pointer! I take it you're referring to the spots where they [`substituteInPlace` specific lines of the CMakeLists during postPatch](https://github.com/NixOS/nixpkgs/blob/e818f3c4b301b48e8f212a2ad67d00aa9f991093/pkgs/development/compilers/dart/package-source-builders/flutter_volume_controller/default.nix#L12-L16)?

If I'm not mistaken, I think the CMakeLists giving trouble is in one of the dependencies, not this project's source itself; the call stack points to `flutter/ephemeral/.plugin_symlinks/objectbox_flutter_libs/linux/CMakeLists.txt:68` which seems to be set up by https://github.com/BlueBubblesApp/bluebubbles-app/blob/master/linux/flutter/generated_plugins.cmake.

And indeed, the dep objectbox_flutter_libs seems to have the problematic FetchContent_Populate:
https://github.com/objectbox/objectbox-dart/blob/27b29f87b5833e0fc9d5ac60a937178935f85486/flutter_libs/linux/CMakeLists.txt#L60-L69

Do you know of any analogous situations I could reference, where the bit to be patched is in one of the deps? Am I thinking about this wrong?
