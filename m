From: "impl" <impl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] p4: 2021.2.2201121 -> 2022.1.2305383, build from source and remove unfree binaries
Date: Sun, 09 Oct 2022 22:52:10 +0000
Message-ID: <190105.rc990852085@nixpkgs.nixlore.dev>
In-Reply-To: <190105.rc990559939@nixpkgs.nixlore.dev>
References: <190105@nixpkgs.nixlore.dev> <190105.rc990559939@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/190105#discussion_r990852085
X-GitHub-Login: impl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/version-management/p4/default.nix b/pkgs/applications/version-management/p4/default.nix
> @@ -1,31 +1,108 @@
> [...]
> +    ++ lib.optionals
> +      (stdenv.cc.isClang || (stdenv.cc.isGNU && lib.versionAtLeast stdenv.cc.cc.version "11.0.0"))
> +      [ "-include" "limits" "-include" "thread" ];
> +  MALLOC_OVERRIDE = "no";
> +  SSLINCDIR = "${lib.getDev opensslStatic}/include";
> +  SSLLIBDIR = "${lib.getLib opensslStatic}/lib";
> +  MACOSX_SDK = lib.optionalString stdenv.isDarwin "${emptyDirectory}";
> +  "LIBC++DIR" = lib.optionalString stdenv.isDarwin "${libcxxUnified}/lib";

I moved all of them except CCFLAGS and C++FLAGS which are Jam's standard equivalent to the autotools/make convention of CFLAGS and CXXFLAGS, respectively, so they felt like they could stay at the top level. Since they're built from a list of conditionals it's also harder to put them inside a `preBuild`-style script that maintains readability.
