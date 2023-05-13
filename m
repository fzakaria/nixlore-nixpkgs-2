From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mpvScripts.webtorrent-mpv-hook: fix build on aarch64-linux
Date: Sat, 13 May 2023 17:06:16 +0000
Message-ID: <231702.rc1193014494@nixpkgs.nixlore.dev>
In-Reply-To: <231702.patch.3f1ff3edafcb@nixpkgs.nixlore.dev>
References: <231702@nixpkgs.nixlore.dev> <231702.patch.3f1ff3edafcb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/231702#discussion_r1193014494
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/video/mpv/scripts/webtorrent-mpv-hook.nix b/pkgs/applications/video/mpv/scripts/webtorrent-mpv-hook.nix
> @@ -21,6 +21,10 @@ buildNpmPackage rec {
>    npmDepsHash = "sha256-GpNUJ5ZCgMjSYLqsIE/RwkTSFT3uAhxrHPe7XvGDRHE=";
>    makeCacheWritable = true;
>  
> +  nativeBuildInputs = [
> +    python3 # Fixes node-gyp on aarch64-linux

very weird that its only required on aarch64-linux, please add a comment with the error
