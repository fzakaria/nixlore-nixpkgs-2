From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] koreader: 2022.08 -> 2023.04
Date: Sun, 07 May 2023 18:45:10 +0000
Message-ID: <229766.rc1186897436@nixpkgs.nixlore.dev>
In-Reply-To: <229766.patch.197b1cddaec1@nixpkgs.nixlore.dev>
References: <229766@nixpkgs.nixlore.dev> <229766.patch.197b1cddaec1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/229766#discussion_r1186897436
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/koreader/default.nix b/pkgs/applications/misc/koreader/default.nix
> @@ -10,15 +10,25 @@
> [...]
> +let
> +  font-droid = nerdfonts.override { fonts = [ "DroidSansMono" ]; };
> +
> +  patchedLuajit = luajit.overrideAttrs (old: {
> +    patches = (old.patches or []) ++ [
> +      (fetchurl {
> +        url = "https://raw.githubusercontent.com/koreader/koreader-base/4216c40d662660c9bbc48e79893b437e97518254/thirdparty/luajit/koreader-luajit-enable-table_pack.patch";
> +        sha256 = "00wr4q4w5s4k5na7sganvzwmkx7vgbmavi3k54v6y780pyqqm9j8";

```suggestion
        url = "https://github.com/koreader/koreader-base/raw/4216c40d662660c9bbc48e79893b437e97518254/thirdparty/luajit/koreader-luajit-enable-table_pack.patch";
        hash = "00wr4q4w5s4k5na7sganvzwmkx7vgbmavi3k54v6y780pyqqm9j8";
```
