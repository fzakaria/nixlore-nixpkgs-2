From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] keepassxc: Avoid absolute path to fix autostart
Date: Sat, 25 Jun 2022 22:28:25 +0000
Message-ID: <178880.rc906730348@nixpkgs.nixlore.dev>
In-Reply-To: <178880.rc906712523@nixpkgs.nixlore.dev>
References: <178880@nixpkgs.nixlore.dev> <178880.rc906712523@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/178880#discussion_r906730348
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/keepassx/community.nix b/pkgs/applications/misc/keepassx/community.nix
> @@ -57,6 +58,11 @@ stdenv.mkDerivation rec {
>    NIX_LDFLAGS = optionalString stdenv.isDarwin "-rpath ${libargon2}/lib";
>  
>    patches = [
> +    (fetchpatch {
> +      # autostart: Linux: Exec= filename not absolute path
> +      url = "https://github.com/keepassxreboot/keepassxc/pull/8191.patch";

> `git grep -E '/pull/[0-9]+\.(diff|patch)'` made the impression on me that this is in fact allowed in nixpkgs.

grepping through source code does not always reflect current policies as many old things are not updated within a reasonable timeframe.
