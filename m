From: "samuela" <samuela@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] cudaPackages: add cudaFlags
Date: Wed, 14 Dec 2022 03:22:44 +0000
Message-ID: <205351.rc1047973818@nixpkgs.nixlore.dev>
In-Reply-To: <205351.rc1044823931@nixpkgs.nixlore.dev>
References: <205351@nixpkgs.nixlore.dev> <205351.rc1044823931@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/205351#discussion_r1047973818
X-GitHub-Login: samuela
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/science/math/cudnn/generic.nix b/pkgs/development/libraries/science/math/cudnn/generic.nix
> @@ -2,21 +2,22 @@
> [...]
>    # as well as statically linked .a files.  However, CUDNN is quite large
>    # (multiple gigabytes), so you can save some space in your nix store by
>    # removing the statically linked libraries if you are not using them.
>    #
>    # Setting this to true removes the statically linked .a files.
>    # Setting this to false keeps these statically linked .a files.
> -  removeStatic ? false
> +  removeStatic ? config.cudaRemoveStatic or false

Hmm, I see where you're coming from here. I'm not necessarily opposed to providing that flag eventually, but I'd like to keep that refactor for a separate PR once it actually becomes relevant in multiple places. Otherwise we risk ending up in this limbo situation where we only have a single user of this flag and it's forgotten why it's there and what it was intended for. Best to keep scope of each PR as small as possible.
