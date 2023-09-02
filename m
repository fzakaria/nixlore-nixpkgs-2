From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wl-clipboard: fix image data mime type detection
Date: Sat, 02 Sep 2023 00:35:55 +0000
Message-ID: <251474.rc1313660777@nixpkgs.nixlore.dev>
In-Reply-To: <251474.patch.61ead5b89000@nixpkgs.nixlore.dev>
References: <251474@nixpkgs.nixlore.dev> <251474.patch.61ead5b89000@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/251474#discussion_r1313660777
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/wayland/wl-clipboard/default.nix b/pkgs/tools/wayland/wl-clipboard/default.nix
> @@ -21,18 +23,24 @@ stdenv.mkDerivation rec {
> [...]
>    buildInputs = [ wayland wayland-protocols ];
>  
>    mesonFlags = [
>      "-Dfishcompletiondir=share/fish/vendor_completions.d"
>    ];
>  
> +  # Fix for https://github.com/NixOS/nixpkgs/issues/251261
> +  postInstall = ''

```suggestion
  postInstall = lib.optionalString (!xdg-utils.meta.broken) ''
```

xdg-utils doesn't cross-compile
