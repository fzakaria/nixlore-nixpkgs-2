From: "cdepillabout" <cdepillabout@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Fix GHC bootstrap in pkgsMusl and include patch for binutils/16177
Date: Wed, 18 Nov 2020 02:47:14 +0000
Message-ID: <103183.rc525681173@nixpkgs.nixlore.dev>
In-Reply-To: <103183.patch.b3640e024f01@nixpkgs.nixlore.dev>
References: <103183@nixpkgs.nixlore.dev> <103183.patch.b3640e024f01@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/103183#discussion_r525681173
X-GitHub-Login: cdepillabout
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/misc/binutils/default.nix b/pkgs/development/tools/misc/binutils/default.nix
> @@ -79,7 +79,8 @@ stdenv.mkDerivation {
>      ./0001-x86-Add-a-GNU_PROPERTY_X86_ISA_1_USED-note-if-needed.patch
>      ./0001-x86-Properly-merge-GNU_PROPERTY_X86_ISA_1_USED.patch
>      ./0001-x86-Properly-add-X86_ISA_1_NEEDED-property.patch
> -  ] ++ lib.optional stdenv.targetPlatform.isiOS ./support-ios.patch;
> +  ] ++ lib.optional stdenv.targetPlatform.isiOS ./support-ios.patch
> +    ++ lib.optional stdenv.targetPlatform.isAarch32 ./R_ARM_COPY.patch;

Could you leave a short comment above this line with a description of what this patch does, why it is needed, and when we can expect to remove it (if ever)?
