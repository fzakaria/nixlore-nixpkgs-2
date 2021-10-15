From: "zakame" <zakame@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mpvacious: 0.14 -> 0.15
Date: Fri, 15 Oct 2021 09:33:49 +0000
Message-ID: <139795.rc729670342@nixpkgs.nixlore.dev>
In-Reply-To: <139795.patch.14d0e5ad9f12@nixpkgs.nixlore.dev>
References: <139795@nixpkgs.nixlore.dev> <139795.patch.14d0e5ad9f12@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/139795#discussion_r729670342
X-GitHub-Login: zakame
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/video/mpv/scripts/mpvacious.nix b/pkgs/applications/video/mpv/scripts/mpvacious.nix
> @@ -1,32 +1,42 @@
> -{ lib, stdenvNoCC, fetchFromGitHub, curl, xclip }:
> +{ lib
> +, stdenvNoCC
> +, fetchFromGitHub
> +, curl
> +, wl-clipboard
> +, xclip

I suspect we can test for X11 or Wayland features here:
```suggestion
, wl-clipboard
, xclip
, waylandSupport ? true
, x11Support ? true
```

Maybe we'd want `buildInputs` for `wl-clipboard` and `xclip` as well, as this script wouldn't be too useful otherwise:

```nix
  buildInputs = [ curl ]
    ++ lib.optionals waylandSupport [ wl-clipboard ]
    ++ lib.optionals x11Support [ xclip ];
```
