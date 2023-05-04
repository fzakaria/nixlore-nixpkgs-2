From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] koreader: 2022.08 -> 2023.04
Date: Thu, 04 May 2023 22:13:49 +0000
Message-ID: <229766.rc1185564102@nixpkgs.nixlore.dev>
In-Reply-To: <229766.patch.197b1cddaec1@nixpkgs.nixlore.dev>
References: <229766@nixpkgs.nixlore.dev> <229766.patch.197b1cddaec1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/229766#discussion_r1185564102
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/koreader/default.nix b/pkgs/applications/misc/koreader/default.nix
> @@ -10,15 +10,25 @@
> [...]
>  , nerdfonts }:
> -let font-droid = nerdfonts.override { fonts = [ "DroidSansMono" ]; };
> +let
> +  font-droid = nerdfonts.override { fonts = [ "DroidSansMono" ]; };
> +
> +  patchedLuajit = luajit.overrideAttrs (old: old // {
> +    patches = (old.patches or []) ++ [
> +      (builtins.fetchurl {

```suggestion
      (fetchurl {
```

`builtins.fetchurl` is forbidden.
