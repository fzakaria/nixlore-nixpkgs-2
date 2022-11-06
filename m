From: "Yarny0" <Yarny0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/13] foomatic-db ppd files
Date: Sun, 06 Nov 2022 19:00:56 +0000
Message-ID: <133537.rc1014877068@nixpkgs.nixlore.dev>
In-Reply-To: <133537.rc1010101275@nixpkgs.nixlore.dev>
References: <133537@nixpkgs.nixlore.dev> <133537.rc1010101275@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/133537#discussion_r1014877068
X-GitHub-Login: Yarny0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/misc/cups/drivers/foomatic-db-engine/default.nix b/pkgs/misc/cups/drivers/foomatic-db-engine/default.nix
> @@ -0,0 +1,81 @@
> [...]
> +  # they might add or enhance some funcionality:
> +  # cups cups-filters curl netcat-gnu samba wget
> +
> +  nativeBuildInputs = [ autoconf automake file makeWrapper ];
> +  # The following package would be "found"
> +  # by the configure script if available,
> +  # it might improve something in the final package:
> +  # a2ps ghostscript

Sadly, the README file didn't really help here.  It recommends to have a couple of additional programs installed, but some of those are not really used by the engine package (probably just recommended to make certain PPD files work).  Other dependencies are not mentioned in the README.

I tracked down the references in the perl code: `ghostscript` and `a2ps` are not used at all; they do not alter the output of the package in any way.  The other dependencies expand the functionalities of the scripts `foomatic-{configure,getpjloptions,printjob}`.  From what I understand, these script can be used to modify printer configuration (e.g. add CUPS queues) or submit print jobs, so they are indeed not used in the process of PPD file generation.

I added three switches `withCupsAccess`, `withSocketAccess` and `withSMBAccess` that control the addition of optional dependencies, as you suggested.  I was thinking about the common name `with...Support` that is used elsewhere in nixpkgs, but concluded it might confuse other contributors into thinking that `foomatic-db-engine` or the PPD files it generates cannot be used with cups unless `withCupsSupport` is enabled.  The name `with...Access` makes it more clear that this is only needed if the resulting package is going to be used to *access* one of those entites directly.

Those new switches are the result of my interpretation of the perl code (in particular, the `sysdeps` structure created by `makeDefaults.pm`).  I'm quite sure that access to cups, to network socket and to SMB can be separated the way presented here.  It might even be possible to divide the cups access feature up further in a meaningful way, but from looking at the code, I can't spot an obvious way to do this.
