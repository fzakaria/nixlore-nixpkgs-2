From: "felixsinger" <felixsinger@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] coreboot-toolchain: remove hardcoded hash of 21.11's `x86_64-linux.stdenv`
Date: Mon, 02 May 2022 12:48:38 +0000
Message-ID: <171223.rc862815401@nixpkgs.nixlore.dev>
In-Reply-To: <171223.rc862805543@nixpkgs.nixlore.dev>
References: <171223@nixpkgs.nixlore.dev> <171223.rc862805543@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/171223#discussion_r862815401
X-GitHub-Login: felixsinger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/misc/coreboot-toolchain/default.nix b/pkgs/development/tools/misc/coreboot-toolchain/default.nix
> @@ -22,14 +22,14 @@ let
> [...]
> -        sha256 = "073n8yid3v0l9wgwnrdqrlgzaj9mnhs33a007dgr7xq3z0iw3i52";
> +        sha256 = "sha256-PCum+IvJ136eZQLovUi9u4xTLLs17MkMP5Oc0/2mMY4=";
>          fetchSubmodules = false;
>          leaveDotGit = true;
>          postFetch = ''
> -          patchShebangs $out/util/crossgcc/buildgcc
> -          PATH=${lib.makeBinPath [ getopt ]}:$PATH $out/util/crossgcc/buildgcc -W > $out/.crossgcc_version
> +          PATH=${lib.makeBinPath [ getopt ]}:$PATH ${stdenv.shell} $out/util/crossgcc/buildgcc -W > $out/.crossgcc_version

Is that what `the nix store-path of stdenv.shell is now hardwired into the hash above.` refers to? How should I know what "hardwired" means?

Please rewrite the problem statement, so that your changes are stated clearly, and also put these as commit message into their specific patches, so that each patch can be reviewed properly.
