From: "stephank" <stephank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/27] swift: split build & Darwin support.
Date: Mon, 16 Jan 2023 18:56:00 +0000
Message-ID: <189977.rc1071517422@nixpkgs.nixlore.dev>
In-Reply-To: <189977.rc1014374613@nixpkgs.nixlore.dev>
References: <189977@nixpkgs.nixlore.dev> <189977.rc1014374613@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/189977#discussion_r1071517422
X-GitHub-Login: stephank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/swift/swiftpm/default.nix b/pkgs/development/compilers/swift/swiftpm/default.nix
> @@ -0,0 +1,469 @@
> [...]
> +      owner = "apple";
> +      repo = "swift-package-manager";
> +      rev = "swift-${version}-RELEASE";
> +      hash = "sha256-MZah+/XfeK46YamxwuE3Kiv+u5bj7VmjEh6ztDF+0j4=";
> +    };
> +    nativeBuildInputs = [ makeWrapper ];
> +    # Required at run-time for the host platform to build package manifests.
> +    propagatedBuildInputs = [ Foundation ];

If I understand correctly, because swiftpm is used as a `nativeBuildInput` in a dependant derivation, using `propagatedNativeBuildInputs` here would sum the 'native' offsets: https://nixos.org/manual/nixpkgs/stable/#var-stdenv-propagatedNativeBuildInputs

So, in the dependant, it's the difference between having `Foundation` as an extra `nativeBuildInput` (`depsBuildHost`) or an extra `depsBuildBuild`.

And then, it shouldn't matter, I think? The 'target' is irrelevant for Foundation, all that matters is that its host platform is the build platform, so swiftpm can execute the manifest on the build platform.

This is all very confusing, imo, but I'm currently at: Foundation should be pulled in for the same platforms as swiftpm itself in this case, and `propagatedBuildInputs` does that, whereas `propagatedNativeBuildInputs` adds some additional offset.
