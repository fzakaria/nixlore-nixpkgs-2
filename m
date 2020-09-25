From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] hotdoc: init at 0.12.2
Date: Fri, 25 Sep 2020 15:56:29 +0000
Message-ID: <98767.rc495082607@nixpkgs.nixlore.dev>
In-Reply-To: <98767.patch.fb2fc9552aac@nixpkgs.nixlore.dev>
References: <98767@nixpkgs.nixlore.dev> <98767.patch.fb2fc9552aac@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/98767#discussion_r495082607
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/hotdoc/default.nix b/pkgs/development/tools/hotdoc/default.nix
> @@ -0,0 +1,68 @@
> [...]
> +  ];
> +
> +  preConfigure =
> +    # Cmake is needed to build a c extension CMARK, that's found inside the
> +    # source tarball. We add cmake to PATH here, and not in nativeBuildInputs,
> +    # since it's not as the main build system of the project.
> +  ''
> +    export PATH="$PATH:${lib.getBin cmake}/bin"

That does not change the fact that `cmake` is a build dependency. You will just need to use `dontUseCmakeConfigure = true;`.
