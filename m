From: "LnL7" <LnL7@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] boolector: enable darwin build
Date: Sun, 18 Oct 2020 18:44:42 +0000
Message-ID: <100750.rc507198083@nixpkgs.nixlore.dev>
In-Reply-To: <100750.patch.da3c0ca0ddc4@nixpkgs.nixlore.dev>
References: <100750@nixpkgs.nixlore.dev> <100750.patch.da3c0ca0ddc4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/100750#discussion_r507198083
X-GitHub-Login: LnL7
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/logic/boolector/default.nix b/pkgs/applications/science/logic/boolector/default.nix
> @@ -40,22 +38,61 @@ stdenv.mkDerivation rec {
> [...]
> +    if stdenv.isDarwin then postCheckDarwin
> +    else "";
> +  preCheckDarwin = ''
> +    # back those up since we modify dylibs for tests
> +    cp -r lib lib.back
> +    cp -r bin bin.back
> +
> +    install_name_tool -change libgtest.dylib `pwd`/lib/libgtest.dylib lib/libgtest_main.dylib

Does the build set the install_name correctly in the final library? On darwin `DYLD_LIBRARY_PATH` can be used instead of patching stuff, similar to how that's currently done for the linux build.
