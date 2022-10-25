From: "panicgh" <panicgh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] imhex: 1.19.3 -> 1.24.3
Date: Tue, 25 Oct 2022 17:34:21 +0000
Message-ID: <197762.rc1004768253@nixpkgs.nixlore.dev>
In-Reply-To: <197762.patch.03f32348f470@nixpkgs.nixlore.dev>
References: <197762@nixpkgs.nixlore.dev> <197762.patch.03f32348f470@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/197762#discussion_r1004768253
X-GitHub-Login: panicgh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/imhex/default.nix b/pkgs/applications/editors/imhex/default.nix
> @@ -77,6 +77,7 @@ gcc12Stdenv.mkDerivation rec {
>    postInstall = ''
>      ln -s $out/share/imhex/plugins $out/bin/

The built-in plugin is found even when the symlink is not there. But I'm not sure if the files from `patterns_src` are correctly loaded (maybe they should go somewhere in `$out/lib/imhex` instead of `$out/share/imhex`).

```suggestion
```
