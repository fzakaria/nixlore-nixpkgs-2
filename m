From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] onioncircuits: 0.5 -> 0.7
Date: Tue, 09 May 2023 15:32:37 +0000
Message-ID: <230885.rc1188787787@nixpkgs.nixlore.dev>
In-Reply-To: <230885.patch.bac1ad867fb8@nixpkgs.nixlore.dev>
References: <230885@nixpkgs.nixlore.dev> <230885.patch.bac1ad867fb8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/230885#discussion_r1188787787
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/security/onioncircuits/default.nix b/pkgs/tools/security/onioncircuits/default.nix
> @@ -1,31 +1,54 @@
> [...]
> +  format = "other";
>  
> -  postFixup = ''
> -    wrapProgram "$out/bin/onioncircuits" \
> -      --prefix GI_TYPELIB_PATH : "$GI_TYPELIB_PATH" \
> -      --prefix XDG_DATA_DIRS : "$out/share:${gnome.adwaita-icon-theme}/share"
> +  nativeBuildInputs = [ wrapGAppsHook intltool gobject-introspection ];
> +  propagatedBuildInputs = with python3.pkgs; [ stem distutils_extra pygobject3 ];

```suggestion
  nativeBuildInputs = [
    wrapGAppsHook
    intltool
    gobject-introspection
  ];

  propagatedBuildInputs = with python3.pkgs; [
    stem
    distutils_extra
    pygobject3
  ];
```

Increases readability, maybe we can also sort those lists.
