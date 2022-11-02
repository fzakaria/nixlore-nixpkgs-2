From: "toonn" <toonn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/27] swift: split build & Darwin support.
Date: Wed, 02 Nov 2022 14:01:30 +0000
Message-ID: <189977.rc1011813960@nixpkgs.nixlore.dev>
In-Reply-To: <189977.patch.dcb0eaf66d3a@nixpkgs.nixlore.dev>
References: <189977@nixpkgs.nixlore.dev> <189977.patch.dcb0eaf66d3a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/189977#discussion_r1011813960
X-GitHub-Login: toonn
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

Is there any way (FFI?) to share these changes between Swift and C++?
