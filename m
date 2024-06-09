From: "pluiedev" <pluiedev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Windscribe
Date: Sun, 09 Jun 2024 21:36:07 +0000
Message-ID: <158368.c2156800273@nixpkgs.nixlore.dev>
In-Reply-To: <158368@nixpkgs.nixlore.dev>
References: <158368@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/158368#issuecomment-2156800273
X-GitHub-Login: pluiedev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I also tried my hand at building Windscribe from scratch, but it has some... *unique* difficulties. The official build script just completely ignores all parameters set by Nix that allows CMake to work properly, and requires a jank symlink of Qt libraries to `./build-libs/qt` to work. 

On the other hand, completely ignoring the build script doesn't work either, since there's no overarching CMakeLists.txt (for some reason), so you have to manually run `cmakeConfigurePhase` on every single subdep manually. And then, you get the fun issue of the linker failing to detect `boost_filesystem` and the network access manager requiring [experimental ECH support for curl](https://curl.se/libcurl/c/CURLOPT_ECH.html), which requires either BoringSSL or WolfSSL support to be enabled, which means recompiling curl...

Honestly, repackaging the deb file is probably the easiest way to go here because the build system is just *such* a PITA. I really wonder how they even got it working.
