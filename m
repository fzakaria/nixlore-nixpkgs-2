From: "symphorien" <symphorien@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] ffmpeg-full: better support for cross-compilation to windows, add openh264
Date: Sat, 29 Jan 2022 21:14:59 +0000
Message-ID: <153863.rc795093922@nixpkgs.nixlore.dev>
In-Reply-To: <153863.rc780740536@nixpkgs.nixlore.dev>
References: <153863@nixpkgs.nixlore.dev> <153863.rc780740536@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/153863#discussion_r795093922
X-GitHub-Login: symphorien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/misc/binutils/windres-locate-gcc.patch b/pkgs/development/tools/misc/binutils/windres-locate-gcc.patch
> @@ -0,0 +1,19 @@
> [...]
> ++      if (slash && dash) {
> ++        cpp_pipe = look_for_default(cmd, slash + 1, dash - slash, preprocargs, filename);
> ++      }
> ++
> ++      if (dash && ! cpp_pipe)
> + 	{
> + 	  /* First, try looking for a prefixed gcc in the windres
> + 	     directory, with the same prefix as windres */

The logic you describe seems reasonable, even outside nixpkgs, maybe send the patch upstream ?
