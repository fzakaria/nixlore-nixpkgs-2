From: "nh2" <nh2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Fix GHC bootstrap in pkgsMusl and include patch for binutils/16177
Date: Wed, 25 Nov 2020 20:22:02 +0000
Message-ID: <103183.rc530623988@nixpkgs.nixlore.dev>
In-Reply-To: <103183.patch.b3640e024f01@nixpkgs.nixlore.dev>
References: <103183@nixpkgs.nixlore.dev> <103183.patch.b3640e024f01@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/103183#discussion_r530623988
X-GitHub-Login: nh2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/misc/binutils/default.nix b/pkgs/development/tools/misc/binutils/default.nix
> @@ -101,6 +101,10 @@ stdenv.mkDerivation {
>      ./patches/2.31/0001-x86-Properly-add-X86_ISA_1_NEEDED-property.patch
>    ]
>    ++ lib.optional stdenv.targetPlatform.isiOS ./support-ios.patch
> +  ++ # This patch was suggested by Nick Clifton to fix
> +     # https://sourceware.org/bugzilla/show_bug.cgi?id=16177
> +     # It can be removed when that 7-year-old bug is closed.

Please add to the comment what the patch's _purpose_ is / why nixpkgs needs it; it's not immediately obvious even from the issue description. Linking to https://github.com/NixOS/nixpkgs/issues/85924 would also be fine.
