From: "s1341" <s1341@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] treewide: Support aarch64-android using minimal prebuilt components
Date: Mon, 10 May 2021 03:42:55 +0000
Message-ID: <117591.rc629031234@nixpkgs.nixlore.dev>
In-Reply-To: <117591.rc628914210@nixpkgs.nixlore.dev>
References: <117591@nixpkgs.nixlore.dev> <117591.rc628914210@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/117591#discussion_r629031234
X-GitHub-Login: s1341
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/cc-wrapper/default.nix b/pkgs/build-support/cc-wrapper/default.nix
> @@ -372,8 +372,6 @@ stdenv.mkDerivation {
>      + optionalString (libcxx.isLLVM or false) (''
>        echo "-isystem ${lib.getDev libcxx}/include/c++/v1" >> $out/nix-support/libcxx-cxxflags
>        echo "-stdlib=libc++" >> $out/nix-support/libcxx-ldflags
> -    '' + lib.optionalString stdenv.targetPlatform.isLinux ''

Right. Good catch.
