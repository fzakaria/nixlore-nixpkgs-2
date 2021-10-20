From: "trofi" <trofi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] treewide: migrate to -fno-common
Date: Wed, 20 Oct 2021 06:56:19 +0000
Message-ID: <110571.c947381832@nixpkgs.nixlore.dev>
In-Reply-To: <110571@nixpkgs.nixlore.dev>
References: <110571@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/110571#issuecomment-947381832
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

On Tue, 19 Oct 2021 15:33:10 -0700
toonn ***@***.***> wrote:

> @toonn commented on this pull request.
> 
> 
> 
> > @@ -17,6 +17,11 @@ in stdenv.mkDerivation {  
>  
>    enableParallelBuilding = true;
>  
> +  # GCC 10 changed this default, causing cpio not to compile. This was
> +  # necessary as of Jan 2021 (version 2.13); if a new release comes out, check
> +  # if it's still needed and remove it if not.
> +  NIX_CFLAGS_COMPILE = "-fcommon";
> 
> I ran into this for #126411 too. I opted for patches in the cases I came across because I figured they'd break sooner and trigger people to reevaluate them. For cpio in particular I've also sent [an email to upstream](https://lists.gnu.org/archive/html/bug-cpio/2021-04/msg00016.html) (no response so far). So I'm in favor of having this apply for Darwin and clang too : )

cpio specifically should already be fixed upstream as:
  https://git.savannah.gnu.org/cgit/cpio.git/commit/?id=641d3f489cf6238bb916368d4ba0d9325a235afb
and in nixpkgs as:
  https://github.com/NixOS/nixpkgs/pull/137491/commits/f55fb21340b7fce2077656674e22145bf40bc3cf

-- 

  Sergei
