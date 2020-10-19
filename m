From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python: pyxdg: 0.26 -> 0.27
Date: Mon, 19 Oct 2020 01:35:08 +0000
Message-ID: <101045.rc507327021@nixpkgs.nixlore.dev>
In-Reply-To: <101045.patch.40389df3d223@nixpkgs.nixlore.dev>
References: <101045@nixpkgs.nixlore.dev> <101045.patch.40389df3d223@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/101045#discussion_r507327021
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pyxdg/default.nix b/pkgs/development/python-modules/pyxdg/default.nix
> @@ -6,24 +6,16 @@
> [...]
> -    # see: https://gitlab.freedesktop.org/xdg/pyxdg/-/merge_requests/5
> -    (fetchpatch {
> -      url = "https://gitlab.freedesktop.org/xdg/pyxdg/-/commit/78405aaa34463db2c6f33ca28ae2293dd3bb1e91.patch";
> -      sha256 = "17cjax546rkqv5kvwczjqjdd6vmlvcxjanz0296dlfq23j2wbx63";
> -    })
> -  ];
> -
>    meta = with stdenv.lib; {

Replace the `stdenv` include (L1) directly with `lib`, the indirection is unnecessary. Then we can do this:

```suggestion
  meta = with lib; {
```
