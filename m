From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] emacsMacport: fix aarch64-darwin
Date: Tue, 30 Nov 2021 20:00:14 +0000
Message-ID: <147603.rc759616712@nixpkgs.nixlore.dev>
In-Reply-To: <147603.patch.f2ced99ef8c3@nixpkgs.nixlore.dev>
References: <147603@nixpkgs.nixlore.dev> <147603.patch.f2ced99ef8c3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/147603#discussion_r759616712
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/emacs/macport.nix b/pkgs/applications/editors/emacs/macport.nix
> @@ -33,17 +33,19 @@ stdenv.mkDerivation rec {
> [...]
>      ImageCaptureCore GSS ImageIO   # may be optional
> -  ];
> +  ] ++ lib.optionals stdenv.isAarch64 [ UniformTypeIdentifiers sigtool ];
>  
>    postUnpack = ''
>      mv $sourceRoot $name
> -    tar xzf $macportSrc -C $name --strip-components=1
> +    tar xzfv $macportSrc -C $name --strip-components=1

Is that left from debugging? I would prefer not spamming the build log.
