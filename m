From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libreoffice: wrapper rewrite
Date: Tue, 07 Mar 2023 18:58:54 +0000
Message-ID: <219166.rc1128409866@nixpkgs.nixlore.dev>
In-Reply-To: <219166.rc1127267472@nixpkgs.nixlore.dev>
References: <219166@nixpkgs.nixlore.dev> <219166.rc1127267472@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/219166#discussion_r1128409866
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/office/libreoffice/default.nix b/pkgs/applications/office/libreoffice/default.nix
> @@ -557,20 +564,56 @@ in
> [...]
> +      phonon
> +      qtbase
> +      qtdeclarative
> +      qtsvg
> +      qttools
> +      qtwayland
> +      sonnet
> +    ];

> Why are passing through packages exactly which are not even used?

It's a good question. I took all of the references I found in the original wrapped executable of `libreoffice-qt` that came from the `QT_PLUGIN_PATH` and the `QML2_IMPORT_PATH` environment variables. I'm not sure exactly why all of these dependencies came due to `wrapQt`, but I didn't want to brake anything for any `libreoffice-qt` user out there due to this change.

> What do you mean not used? These are the packages used for generating the paths in the wrappers.

I think @SuperSandro2000 meant that they are not used as dependencies.
