From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gpodder: fix gtk3 wrapping
Date: Wed, 28 Jul 2021 03:22:12 +0000
Message-ID: <131765.rc677943964@nixpkgs.nixlore.dev>
In-Reply-To: <131765.patch.0f2685217c74@nixpkgs.nixlore.dev>
References: <131765@nixpkgs.nixlore.dev> <131765.patch.0f2685217c74@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/131765#discussion_r677943964
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/gpodder/default.nix b/pkgs/applications/audio/gpodder/default.nix
> @@ -29,8 +29,11 @@ python3Packages.buildPythonApplication rec {
>      glibcLocales
>    ];
>  
> +  strictDeps = false;

```suggestion
  # as of 2021-07, the gobject-introspection setup hook does not
  # work with `strictDeps` enabled, thus for proper `wrapGAppsHook`
  # it needs to be disabled explicitly. https://github.com/NixOS/nixpkgs/issues/56943
  strictDeps = false;
```
