From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mpv: apply patch to fix youtube DASH streams
Date: Thu, 16 Mar 2023 12:35:44 +0000
Message-ID: <221071.rc1138588222@nixpkgs.nixlore.dev>
In-Reply-To: <221071.patch.e36ea6fb75f7@nixpkgs.nixlore.dev>
References: <221071@nixpkgs.nixlore.dev> <221071.patch.e36ea6fb75f7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/221071#discussion_r1138588222
X-GitHub-Login: SuperSandro2000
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

```suggestion
      url = "https://github.com/mpv-player/mpv/commit/94c189dae76ba280d9883b16346c3dfb9720687e.patch";
```
