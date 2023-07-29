From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fcitx5-qt: fix gui plugin
Date: Sat, 29 Jul 2023 00:30:29 +0000
Message-ID: <245920.rc1278190570@nixpkgs.nixlore.dev>
In-Reply-To: <245920.patch.e92760602e10@nixpkgs.nixlore.dev>
References: <245920@nixpkgs.nixlore.dev> <245920.patch.e92760602e10@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/245920#discussion_r1278190570
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/inputmethods/fcitx5/fcitx5-qt.nix b/pkgs/tools/inputmethods/fcitx5/fcitx5-qt.nix
> @@ -48,6 +48,12 @@ mkDerivation rec {
>      libXdmcp
>    ];
>  
> +  preFixup = ''
> +    qtWrapperArgs+=(
> +      --prefix FCITX_ADDON_DIRS : $out/lib/fcitx5
> +    )
> +  '';

```suggestion
  qtWrapperArgs = [ "--prefix" "FCITX_ADDON_DIRS" ":" "${placeholder "out"}/lib/fcitx5" ];
```

Should be of the same effect.
