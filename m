From: "toonn" <toonn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/54] Darwin stdenv bump LLVM to 11
Date: Wed, 24 Nov 2021 18:37:18 +0000
Message-ID: <126411.rc756341071@nixpkgs.nixlore.dev>
In-Reply-To: <126411.rc756337005@nixpkgs.nixlore.dev>
References: <126411@nixpkgs.nixlore.dev> <126411.rc756337005@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/126411#discussion_r756341071
X-GitHub-Login: toonn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/qt-5/modules/qtwebengine.nix b/pkgs/development/libraries/qt-5/modules/qtwebengine.nix
> @@ -110,6 +110,8 @@ qtModule {
>      # it fails when compiled with -march=sandybridge https://github.com/NixOS/nixpkgs/pull/59148#discussion_r276696940
>      # TODO: investigate and fix properly
>      "-march=westmere"
> +  ] ++ lib.optionals stdenv.isClang [

Good catch. Should definitely have checked this.
