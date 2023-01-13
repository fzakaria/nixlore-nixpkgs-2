From: "9ary" <9ary@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Build the large Terminus font into the kernel
Date: Fri, 13 Jan 2023 14:40:20 +0000
Message-ID: <210205.rc1069538451@nixpkgs.nixlore.dev>
In-Reply-To: <210205.rc1069143268@nixpkgs.nixlore.dev>
References: <210205@nixpkgs.nixlore.dev> <210205.rc1069143268@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/210205#discussion_r1069538451
X-GitHub-Login: 9ary
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/config/console.nix b/nixos/modules/config/console.nix
> @@ -46,7 +46,7 @@ in
>  
>      font = mkOption {
>        type = with types; either str path;
> -      default = "Lat2-Terminus16";
> +      default = "";

Reading the manual for setfont, I found this:
>The default font is a file default (or default8xN if the -N option was given for some number N) perhaps with suitable extension (like .psf).

And indeed, a default8x16 font does exist (but there isn't one that's just default, I don't really know what setfont does then). It might be that this font is identical to the kernel's own default. In this case, it might be better (or even necessary) to handle a null value here, and make that the default. This SE question seems to agree: https://unix.stackexchange.com/questions/710337.
My bad for submitting this without actually testing everything. :stuck_out_tongue:
