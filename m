From: "milahu" <milahu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Package request: Orbit
Date: Tue, 27 Apr 2021 13:49:02 +0000
Message-ID: <94555.c827621371@nixpkgs.nixlore.dev>
In-Reply-To: <94555@nixpkgs.nixlore.dev>
References: <94555@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/94555#issuecomment-827621371
X-GitHub-Login: milahu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

its probably better to (mostly) replace conan with nix

try to satisfy orbit's dependencies with nix packages
patch orbit's CMakeLists.txt to replace `conan_basic_setup(TARGETS)` etc.

if orbit requires a specific version of a package,
use [overrideAttrs](https://nixos.wiki/wiki/Overlays#Overriding_a_version) to get that version, or use an older nix file (e.g. via the [lazamar tool](https://lazamar.co.uk/nix-versions/))

if a package is not yet provided by nix, use conan's build declaration to generate a nix package
this `conan2nix` process can be automated with my `conanfile-analyze.py` tool
to prefetch source files and call `conan install` and `conan build` with the conanfile.py
