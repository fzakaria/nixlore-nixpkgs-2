From: "Emantor" <Emantor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pavucontrol: dropdown patch for wayland support
Date: Mon, 28 Dec 2020 20:29:15 +0000
Message-ID: <107818.rc549477690@nixpkgs.nixlore.dev>
In-Reply-To: <107818.rc549475099@nixpkgs.nixlore.dev>
References: <107818@nixpkgs.nixlore.dev> <107818.rc549475099@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/107818#discussion_r549477690
X-GitHub-Login: Emantor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/pavucontrol/default.nix b/pkgs/applications/audio/pavucontrol/default.nix
> @@ -10,6 +10,14 @@ stdenv.mkDerivation rec {
>      sha256 = "1qhlkl3g8d7h72xjskii3g1l7la2cavwp69909pzmbi2jyn5pi4g";
>    };
>  
> +  patches = [
> +    # Can be removed with the next version bump
> +    (fetchpatch {
> +      name = "streamwidget-fix-drop-down-wayland.patch";
> +      url = "https://gitlab.freedesktop.org/pulseaudio/pavucontrol/-/merge_requests/20.patch";

> Please always use some URLs containing the commit IDs, like `https://gitlab.freedesktop.org/pulseaudio/pavucontrol/-/merge_requests/20/diffs?commit_id=ae278b8643cf1089f66df18713c8154208d9a505.patch` in this case.

This link does not contain a valid patch, I'll just use the commit on master instead: `https://gitlab.freedesktop.org/pulseaudio/pavucontrol/-/commit/ae278b8643cf1089f66df18713c8154208d9a505.patch`.
