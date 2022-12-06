From: "Vonfry" <Vonfry@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] fcitx5-with-addons: fix not found liblua.so
Date: Tue, 06 Dec 2022 13:53:15 +0000
Message-ID: <204642.rc1041003889@nixpkgs.nixlore.dev>
In-Reply-To: <204642.patch.6ea6e3ca2916@nixpkgs.nixlore.dev>
References: <204642@nixpkgs.nixlore.dev> <204642.patch.6ea6e3ca2916@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/204642#discussion_r1041003889
X-GitHub-Login: Vonfry
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/inputmethods/fcitx5/with-addons.nix b/pkgs/tools/inputmethods/fcitx5/with-addons.nix
> @@ -1,17 +1,20 @@
> [...]
>  
>    postBuild = ''
>      wrapProgram $out/bin/fcitx5 \
>        --prefix FCITX_ADDON_DIRS : "$out/lib/fcitx5" \
>        --suffix XDG_DATA_DIRS : "$out/share" \
> -      --suffix PATH : "$out/bin"
> +      --suffix PATH : "$out/bin" \
> +      --suffix LD_LIBRARY_PATH : ${makeLibraryPath (flatten (map (x: x.passthru.extraLdLibraries) addons))}

You should check whether passthru and extraLdLibraries existed for an addon here. For example, `x ? passthru` or `lib.attrsets.hasAttrByPath`, or `lib.attrset.attrByPath` with a default value, or something else.

By the way, fcitx5-lua can work without error now.
