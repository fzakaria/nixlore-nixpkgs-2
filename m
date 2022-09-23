From: "0x715C" <0x715C@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] lapce: 0.1.2 -> unstable-2022-09-21
Date: Fri, 23 Sep 2022 01:37:12 +0000
Message-ID: <192163.rc978204763@nixpkgs.nixlore.dev>
In-Reply-To: <192163.rc977792552@nixpkgs.nixlore.dev>
References: <192163@nixpkgs.nixlore.dev> <192163.rc977792552@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/192163#discussion_r978204763
X-GitHub-Login: 0x715C
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/lapce/default.nix b/pkgs/applications/editors/lapce/default.nix
> @@ -17,28 +17,33 @@
> [...]
>      pkg-config
>      perl
>      copyDesktopItems
> +    wrapGAppsHook # FIX: No GSettings schemas are installed on the system
> +    gobject-introspection
>    ];
>  
> +  cargoPatches = [ ./treesitterfix.patch ];

@tengkuizdihar Unsure where `https://github.com/lapce/lapce/commit/c5a924ef34250e9117e2b57c19c1f29f6b9b3ea7` comes into it, 0.2.0 is the tagged release that we want. As for getting the treesitter patch, I think Sandro means something like this.
```
cargoPatches = [
  (fetchpatch {
    name = "tree-sitter-patch.patch";
    url = "https://github.com/lapce/lapce/compare/v0.2.0...MinusGix:36c0eb5.diff";
    sha256 = lib.fakeSha;
  })
];
cargoHash = lib.fakeHash;
```
