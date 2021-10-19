From: "toonn" <toonn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] treewide: migrate to -fno-common
Date: Tue, 19 Oct 2021 22:32:58 +0000
Message-ID: <110571.rc732290053@nixpkgs.nixlore.dev>
In-Reply-To: <110571.rc563270244@nixpkgs.nixlore.dev>
References: <110571@nixpkgs.nixlore.dev> <110571.rc563270244@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/110571#discussion_r732290053
X-GitHub-Login: toonn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/archivers/cpio/default.nix b/pkgs/tools/archivers/cpio/default.nix
> @@ -17,6 +17,11 @@ in stdenv.mkDerivation {
>  
>    enableParallelBuilding = true;
>  
> +  # GCC 10 changed this default, causing cpio not to compile. This was
> +  # necessary as of Jan 2021 (version 2.13); if a new release comes out, check
> +  # if it's still needed and remove it if not.
> +  NIX_CFLAGS_COMPILE = "-fcommon";

I ran into this for #126411 too. I opted for patches in the cases I came across because I figured they'd break sooner and trigger people to reevaluate them. For cpio in particular I've also sent [an email to upstream](https://lists.gnu.org/archive/html/bug-cpio/2021-04/msg00016.html) (no response so far). So I'm in favor of having this apply for Darwin and clang too : )
