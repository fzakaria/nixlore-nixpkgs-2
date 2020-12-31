From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] freeimage: Unbundle dependencies, fix aarch64 support, and other fixes
Date: Thu, 31 Dec 2020 08:40:08 +0000
Message-ID: <92708.rc550429906@nixpkgs.nixlore.dev>
In-Reply-To: <92708.patch.be94ded77feb@nixpkgs.nixlore.dev>
References: <92708@nixpkgs.nixlore.dev> <92708.patch.be94ded77feb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/92708#discussion_r550429906
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/freeimage/default.nix b/pkgs/development/libraries/freeimage/default.nix
> @@ -1,37 +1,23 @@
> [...]
> -  name = "freeimage-3.18.0";
> +  pname = "freeimage";
> +  version = "unstable-r1859-3.19.0";
>  
> -  src = fetchurl {
> -    url = "mirror://sourceforge/freeimage/FreeImage3180.zip";
> -    sha256 = "1z9qwi9mlq69d5jipr3v2jika2g0kszqdzilggm99nls5xl7j4zl";
> +  src = fetchsvn {

This does not work for me: 

```
A    /nix/store/bdypzn7aabqla5k593vj974amz2d43ra-svn-rr1859/FreeImage/tags/3.18.0/Source/LibOpenJPEG/LibOpenJPEG.2017.vcxproj.filters
A    /nix/store/bdypzn7aabqla5k593vj974amz2d43ra-svn-rr1859/FreeImage/tags/3.18.0/Source/LibOpenJPEG/NEWS
A    /nix/store/bdypzn7aabqla5k593vj974amz2d43ra-svn-rr1859/FreeImage/tags/3.18.0/Source/LibOpenJPEG/THANKS
A    /nix/store/bdypzn7aabqla5k593vj974amz2d43ra-svn-rr1859/FreeImage/tags/3.18.0/Source/LibOpenJPEG/bio.h
A    /nix/store/bdypzn7aabqla5k593vj974amz2d43ra-svn-rr1859/FreeImage/tags/3.18.0/Source/LibOpenJPEG/bio.c
A    /nix/store/bdypzn7aabqla5k593vj974amz2d43ra-svn-rr1859/FreeImage/tags/3.18.0/Source/LibOpenJPEG/cidx_manager.h
A    /nix/store/bdypzn7aabqla5k593vj974amz2d43ra-svn-rr1859/FreeImage/tags/3.18.0/Source/LibOpenJPEG/cio.h
A    /nix/store/bdypzn7aabqla5k593vj974amz2d43ra-svn-rr1859/FreeImage/tags/3.18.0/Source/LibOpenJPEG/dwt.h
A    /nix/store/bdypzn7aabqla5k593vj974amz2d43ra-svn-rr1859/FreeImage/tags/3.18.0/Source/LibOpenJPEG/cio.c
A    /nix/store/bdypzn7aabqla5k593vj974amz2d43ra-svn-rr1859/FreeImage/tags/3.18.0/Source/LibOpenJPEG/event.h
A    /nix/store/bdypzn7aabqla5k593vj974amz2d43ra-svn-rr1859/FreeImage/tags/3.18.0/Source/LibOpenJPEG/function_list.h
A    /nix/store/bdypzn7aabqla5k593vj974amz2d43ra-svn-rr1859/FreeImage/tags/3.18.0/Source/LibOpenJPEG/event.c
A    /nix/store/bdypzn7aabqla5k593vj974amz2d43ra-svn-rr1859/FreeImage/tags/3.18.0/Source/LibOpenJPEG/invert.c
A    /nix/store/bdypzn7aabqla5k593vj974amz2d43ra-svn-rr1859/FreeImage/tags/3.18.0/Source/LibOpenJPEG/image.h
A    /nix/store/bdypzn7aabqla5k593vj974amz2d43ra-svn-rr1859/FreeImage/tags/3.18.0/Source/LibOpenJPEG/image.c
A    /nix/store/bdypzn7aabqla5k593vj974amz2d43ra-svn-rr1859/FreeImage/tags/3.18.0/Source/LibOpenJPEG/invert.h
svn: E120106: ra_serf: The server sent a truncated HTTP response body.
```

Does the svn server also also has an archive option? That might work better.
