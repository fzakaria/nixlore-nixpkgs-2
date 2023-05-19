From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] buildFlutterApplication: Wrap buildDartApplication
Date: Fri, 19 May 2023 17:34:32 +0000
Message-ID: <231483.rc1199211854@nixpkgs.nixlore.dev>
In-Reply-To: <231483.patch.98a7a5edd36d@nixpkgs.nixlore.dev>
References: <231483@nixpkgs.nixlore.dev> <231483.patch.98a7a5edd36d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/231483#discussion_r1199211854
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/dart/build-dart-application/hooks/dart-fixup-hook.sh b/pkgs/build-support/dart/build-dart-application/hooks/dart-fixup-hook.sh
> @@ -0,0 +1,21 @@
> [...]
> +
> +    echo "Providing runtime dependencies"
> +    if [[ ! -z "$runtimeDependencyLibraryPath" ]]; then
> +        # Add runtime library dependencies to the LD_LIBRARY_PATH.
> +        # For some reason, the RUNPATH of the executable is not used to load dynamic libraries in dart:ffi with DynamicLibrary.open().
> +        #
> +        # This could alternatively be fixed with patchelf --add-needed, but this would cause all the libraries to be opened immediately,
> +        # which is not what application authors expect.

but what we should probably do because LD_LIBRARY_PATH taints all programs start from the wrapped program and potentially causing them to load the wrong libraries
