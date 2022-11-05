From: "stephank" <stephank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/27] swift: split build & Darwin support.
Date: Sat, 05 Nov 2022 21:13:49 +0000
Message-ID: <189977.rc1014727717@nixpkgs.nixlore.dev>
In-Reply-To: <189977.rc1011813960@nixpkgs.nixlore.dev>
References: <189977@nixpkgs.nixlore.dev> <189977.rc1011813960@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/189977#discussion_r1014727717
X-GitHub-Login: stephank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/swift/swift-driver/patches/linux-fix-linking.patch b/pkgs/development/compilers/swift/swift-driver/patches/linux-fix-linking.patch
> @@ -0,0 +1,40 @@
> [...]
> + 
> +@@ -116,7 +117,20 @@ extension GenericUnixToolchain {
> +       // just using `clang` and avoid a dependency on the C++ runtime.
> +       let clangTool: Tool =
> +         parsedOptions.hasArgument(.enableExperimentalCxxInterop) ? .clangxx : .clang
> +-      var clangPath = try getToolPath(clangTool)
> ++
> ++      // For Nix, prefer linking using the wrapped system clang, instead of using

They're entirely separate codebases, so I don't see an obvious way to do it.

The C++ code is kinda on the way out. We currently still need it to do the initial bootstrapping, but it's not used afterwards. In a future Swift release (not sure about the timeline on this), an existing Swift toolchain will be required to build Swift, so we'll need to start shipping some bootstrap binaries. I'm hoping the C++ side of things will simply go away at some point as a result.
