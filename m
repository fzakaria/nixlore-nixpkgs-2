From: "TLATER" <TLATER@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Minecraft client no longer works on NixOS
Date: Wed, 20 Sep 2023 20:19:52 +0000
Message-ID: <179323.c1728370856@nixpkgs.nixlore.dev>
In-Reply-To: <179323@nixpkgs.nixlore.dev>
References: <179323@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/179323#issuecomment-1728370856
X-GitHub-Login: TLATER
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Someone pinged me asking for help with this, and I got curious about the actual root cause. Seems nobody has figured it out yet, so I went sleuthing.

### tl;dr: Minecraft versions 1.19 and up are broken with the official launcher because it now tries to download natively compiled, non-Java libraries to execute. This complicates things. As a workaround, use [PrismLauncher](https://search.nixos.org/packages?channel=23.05&show=prismlauncher&from=0&size=50&sort=relevance&type=packages&query=prismlauncher) (and use it anyway since it's open source, ad-free, community maintained, *and* has useful features to boot).

As far as I can tell, the issue is a change in lwjgl, or how it is used. From what I can tell, prior to version 1.19 of the game, the Minecraft launcher would start it with lwjgl 3.2.2. It lists these lwjgl-related libraries in the classpath:

- lwjgl-3.2.2.jar
- lwjgl-jemalloc-3.2.2.jar
- lwjgl-openal-3.2.2.jar
- lwjgl-opengl-3.2.2.jar
- lwjgl-glfw-3.2.2.jar
- lwjgl-stb-3.2.2.jar
- lwjgl-tinyfd-3.2.2.jar

*None of them contain an `lwjgl.so`*, only checksums that refer to such a library. 1.18 and earlier will launch just fine, irrespective of whether the launcher was updated or not.

Since Minecraft version 1.19, it instead has all these libraries:

- lwjgl-glfw-3.3.1.jar
- lwjgl-glfw-3.3.1:natives-linux.jar
- lwjgl-jemalloc-3.3.1.jar
- lwjgl-jemalloc-3.3.1:natives-linux.jar
- lwjgl-openal-3.3.1.jar
- lwjgl-openal-3.3.1:natives-linux.jar
- lwjgl-opengl-3.3.1.jar
- lwjgl-opengl-3.3.1:natives-linux.jar
- lwjgl-stb-3.3.1.jar
- lwjgl-stb-3.3.1:natives-linux.jar
- lwjgl-tinyfd-3.3.1.jar
- lwjgl-tinyfd-3.3.1:natives-linux.jar
- lwjgl-3.3.1.jar
- lwjgl-3.3.1:natives-linux.jar

The `natives-linux` part may already look concerning to anyone familiar with the pains of using precompiled native things on NixOS, and indeed, there is an `lwjgl.so` hidden in `lwjgl-3.3.1:natives-linux.jar`.

From some sleuthing, it looks like lwjgl has always had the option of using native components. It just looks like Microsoft recently flipped over to actually using them. Previously it was instead using the pure java implementation, which naturally had no issues with NixOS.

The good news is that PrismLaucher *also* uses lwjgl-3.3.1, and it *also* uses the native components as far as I can tell, but works in spite of this, so there's no issue with loading the shared library. This means it can probably be fixed without having to do something horrible like patching things at runtime.

The difference is that, since PrismLauncher is compiled natively instead of being a repackaged binary package, it does not modify `LD_LIBRARY_PATH`. My guess is that `LD_LIBRARY_PATH` messes with whatever magic lwjgl/java uses to load its native components from a specific path, and as a result the shared library cannot be found when using the nix package.

Hence, the nix package is broken (for Minecraft versions 1.19 and up). I think it should be marked as such, I'll send up a PR.

I'm unsure why the previously detailed workarounds work. My guess is that somewhere hidden in them there is an env clear that applies only to the launched java instance that gets rid of the packages' `LD_LIBRARY_PATH`.
