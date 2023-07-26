From: "amarshall" <amarshall@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] blender: Build with Draco support
Date: Wed, 26 Jul 2023 13:36:43 +0000
Message-ID: <245535.c1651826083@nixpkgs.nixlore.dev>
In-Reply-To: <245535@nixpkgs.nixlore.dev>
References: <245535@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/245535#issuecomment-1651826083
X-GitHub-Login: amarshall
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@jansol It can’t be left out because (as far as I can tell) libextern_draco isn’t Draco itself, but the [Draco-Blender bridge](https://projects.blender.org/blender/blender/src/commit/5846b9164aa703916bf2608b299c0cb0608cbd2a/extern/draco/CMakeLists.txt) that is statically built against Draco. We could modify the build process to dynamically link against an external Draco, but as you say API+ABI compat is a concern as nixpkgs version is slightly different than Blender vendored version (1.5.6 vs 1.5.2). Blender also [patches Draco](https://projects.blender.org/blender/blender/src/commit/5846b9164aa703916bf2608b299c0cb0608cbd2a/extern/draco/patches/blender.patch), though the current patches appear to just resolve compiler warnings.

So it’d be somewhat non-trivial to use an externally-built Draco, and I’m not sure if the effort is worth it.
