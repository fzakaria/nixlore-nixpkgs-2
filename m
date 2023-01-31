From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] WIP: Pinephone patches 3
Date: Tue, 31 Jan 2023 12:57:57 +0000
Message-ID: <178255.rc1091888271@nixpkgs.nixlore.dev>
In-Reply-To: <178255@nixpkgs.nixlore.dev>
References: <178255@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/178255#discussion_r1091888271
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/libgtop/default.nix b/pkgs/development/libraries/libgtop/default.nix
> @@ -26,12 +27,23 @@ stdenv.mkDerivation rec {
> [...]
>    ];
>  
> +  postPatch = ''
> +    substituteInPlace src/daemon/Makefile.am \
> +      --replace "\`uname -s\`" "DUMMY_KERNEL_NAME" \
> +      --replace "\`uname -r\`" "DUMMY_KERNEL_RELEASE" \
> +      --replace "\`uname -v\`" "DUMMY_KERNEL_VERSION" \
> +      --replace "\`uname -m\`" "DUMMY_KERNEL_MACHINE"

i added deterministic-uname in https://github.com/NixOS/nixpkgs/pull/210102 so this can be removed
