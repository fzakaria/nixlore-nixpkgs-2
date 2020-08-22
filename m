From: "danieldk" <danieldk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] charliecloud: 0.12 -> 0.18
Date: Sat, 22 Aug 2020 13:31:24 +0000
Message-ID: <95888.rc475091203@nixpkgs.nixlore.dev>
In-Reply-To: <95888.patch.1601ff7dd494@nixpkgs.nixlore.dev>
References: <95888@nixpkgs.nixlore.dev> <95888.patch.1601ff7dd494@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/95888#discussion_r475091203
X-GitHub-Login: danieldk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/virtualization/charliecloud/default.nix b/pkgs/applications/virtualization/charliecloud/default.nix
> @@ -1,35 +1,31 @@
> [...]
> +  nativeBuildInputs = [ autoconf automake ];
> +  buildInputs = [ python docker buildah ];
>  
>    preConfigure = ''
> -    substituteInPlace Makefile --replace '/bin/bash' '${stdenv.shell}'
>      patchShebangs test/
> +    patchShebangs autogen.sh
> +    ./autogen.sh

Add `autoreconfHook` to `nativeBuildInputs` and callign `autogen.sh` manually is not needed (possibly the `patchShebangs` could also go). You could then also remove `autoconf` and `automake` from `nativeBuildInputs`.
