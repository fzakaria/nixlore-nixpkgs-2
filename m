From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: KiCad: Create App Bundle with CMake fails on macOS CoreFoundation RPATH @rpath
Date: Sat, 19 Sep 2020 15:12:42 +0000
Message-ID: <98203.c695245025@nixpkgs.nixlore.dev>
In-Reply-To: <98203@nixpkgs.nixlore.dev>
References: <98203@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/98203#issuecomment-695245025
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@hannesweisbach 
It might be easier to just not require bundle to be standalone. Reading the cmake documentation [1], it seems like all you would need to do for this is to somehow disable calls to `fixup_bundle()` in `kicad`. In principle, you should be able to build standalone bundle, but that might require some extra tuning to make it work.

[1] https://cmake.org/cmake/help/latest/module/BundleUtilities.html
