From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mpv: apply patch to fix youtube DASH streams
Date: Wed, 15 Mar 2023 14:11:01 +0000
Message-ID: <221071.rc1137143738@nixpkgs.nixlore.dev>
In-Reply-To: <221071.patch.e36ea6fb75f7@nixpkgs.nixlore.dev>
References: <221071@nixpkgs.nixlore.dev> <221071.patch.e36ea6fb75f7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/221071#discussion_r1137143738
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/video/mpv/default.nix b/pkgs/applications/video/mpv/default.nix
> @@ -93,6 +94,15 @@ in stdenv.mkDerivation (self: {
>      sha256 = "sha256-CoYTX9hgxLo72YdMoa0sEywg4kybHbFsypHk1rCM6tM=";
>    };
>  
> +  patches = [
> +    (fetchpatch {
> +      # fixes EDL error on youtube DASH streams (mpv #11392)
> +      # to be removed on next release
> +      url = "https://patch-diff.githubusercontent.com/raw/mpv-player/mpv/pull/11398.patch";

I don't remember precisely why - maybe it was some advice from @SuperSandro2000, but hashed urls are better suited than github-numbered ones.

But I will not pursue this now.
