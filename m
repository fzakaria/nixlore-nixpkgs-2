From: "IvarWithoutBones" <IvarWithoutBones@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] citra: add build options
Date: Thu, 25 Nov 2021 01:27:07 +0000
Message-ID: <147190.rc756511758@nixpkgs.nixlore.dev>
In-Reply-To: <147190.patch.a51426cefb0f@nixpkgs.nixlore.dev>
References: <147190@nixpkgs.nixlore.dev> <147190.patch.a51426cefb0f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/147190#discussion_r756511758
X-GitHub-Login: IvarWithoutBones
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/misc/emulators/citra/default.nix b/pkgs/misc/emulators/citra/default.nix
> @@ -33,34 +34,39 @@ stdenv.mkDerivation {
> [...]
> -    # we already know the submodules are present
> +    # We already know the submodules are present
>      substituteInPlace CMakeLists.txt \
>        --replace "check_submodules_present()" ""
>  
> -    # Trick configure system.
> +    # Trick configure system
>      sed -n 's,^ *path = \(.*\),\1,p' .gitmodules | while read path; do

This does the same thing as the `substituteInPlace` above, but if I recall correctly it's broken. Let's remove it.
