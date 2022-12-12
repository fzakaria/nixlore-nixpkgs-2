From: "panicgh" <panicgh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dataexplorer: 3.6.2 -> 3.7.3
Date: Mon, 12 Dec 2022 12:43:35 +0000
Message-ID: <203304.rc1045784899@nixpkgs.nixlore.dev>
In-Reply-To: <203304.rc1045662891@nixpkgs.nixlore.dev>
References: <203304@nixpkgs.nixlore.dev> <203304.rc1045662891@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/203304#discussion_r1045784899
X-GitHub-Login: panicgh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/electronics/dataexplorer/default.nix b/pkgs/applications/science/electronics/dataexplorer/default.nix
> @@ -63,5 +63,6 @@ stdenv.mkDerivation rec {
>        binaryNativeCode  # contains RXTXcomm (JNI library with *.so files)
>        binaryBytecode    # contains thirdparty jar files, e.g. javax.json, org.glassfish.json
>      ];
> +    broken = stdenv.hostPlatform.system != "x86_64-linux";

It is supposed to work on Windows, Mac, and Linux, x86_64, i686, ARM, ARM64, .... But with this update it does not work any more on other than x86_64-linux. Someone would have to dig into and improve the build scripts and maybe remove/replace some binary packaged third-party dependencies, JNI libraries etc. For example, the issue in https://github.com/NixOS/nixpkgs/pull/203304#pullrequestreview-1212580700 seems to originate from a x86_64-linux shared library picked up on aarch64-linux.

https://www.nongnu.org/dataexplorer/download.html
