From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [WIP] webkitgtk: fix build on darwin
Date: Sun, 14 Mar 2021 00:12:37 +0000
Message-ID: <116233.rc593818661@nixpkgs.nixlore.dev>
In-Reply-To: <116233.patch.374e34b062c3@nixpkgs.nixlore.dev>
References: <116233@nixpkgs.nixlore.dev> <116233.patch.374e34b062c3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/116233#discussion_r593818661
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/webkitgtk/default.nix b/pkgs/development/libraries/webkitgtk/default.nix
> @@ -63,20 +64,45 @@ stdenv.mkDerivation rec {
> [...]
> +  patches = optionals stdenv.hostPlatform.isLinux [
>      (substituteAll {
>        src = ./fix-bubblewrap-paths.patch;
>        inherit (builtins) storeDir;
>      })
>      ./libglvnd-headers.patch
> -  ];
> +    ./darwin/patch-WTF-wtf-Randomdevice.diff

Could you add a comment to each patch explaining why it is needed, what it does and where does it come from? Ideally, we would use `fetchpatch` to get them.
