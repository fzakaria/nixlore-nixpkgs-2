From: "phip1611" <phip1611@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linux_6_3: build with rust support
Date: Fri, 09 Jun 2023 11:29:30 +0000
Message-ID: <234311.rc1224187536@nixpkgs.nixlore.dev>
In-Reply-To: <234311.patch.439b801c272f@nixpkgs.nixlore.dev>
References: <234311@nixpkgs.nixlore.dev> <234311.patch.439b801c272f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/234311#discussion_r1224187536
X-GitHub-Login: phip1611
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/kernel/manual-config.nix b/pkgs/os-specific/linux/kernel/manual-config.nix
> @@ -106,6 +107,7 @@ stdenv.mkDerivation ({
>        ++ optionals (lib.versionAtLeast version "4.16") [ bison flex ]
>        ++ optionals (lib.versionAtLeast version "5.2")  [ cpio pahole zlib ]
>        ++ optional  (lib.versionAtLeast version "5.8")  elfutils
> +      ++ optionals (lib.versionAtLeast version "6.3")  [ rustc rust-bindgen rustfmt ]

I think you also have to add these to `moduleBuildDependencies` a few lines above.
Otherwise, out-of-tree modules that need rust will not build, I think
