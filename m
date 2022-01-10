From: "marius851000" <marius851000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] ffmpeg-full: better support for cross-compilation to windows, add openh264
Date: Mon, 10 Jan 2022 11:38:59 +0000
Message-ID: <153863.rc781117888@nixpkgs.nixlore.dev>
In-Reply-To: <153863.rc780740536@nixpkgs.nixlore.dev>
References: <153863@nixpkgs.nixlore.dev> <153863.rc780740536@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/153863#discussion_r781117888
X-GitHub-Login: marius851000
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

The original code for this part was
```C
	if (dash)
	{
	  /* First, try looking for a prefixed gcc in the windres
	     directory, with the same prefix as windres */

	  cpp_pipe = look_for_default (cmd, program_name, dash - program_name + 1,
				       preprocargs, filename);
	}

      if (slash && ! cpp_pipe)
	{
	  /* Next, try looking for a gcc in the same directory as
             that windres */

	  cpp_pipe = look_for_default (cmd, program_name, slash - program_name + 1,
				       preprocargs, filename);
	}

      if (! cpp_pipe)
	{
	  /* Sigh, try the default */

	  cpp_pipe = look_for_default (cmd, "", 0, preprocargs, filename);
	}
```
The cpp_pipe is pointer to an open file (I think it's the gcc binary).

slash contain a pointer to the last ``/`` in the filename in memory, and dash a pointer to the last ``-``.

Then, it look for gcc (without this patch) in 3 different place (ordered by search order):

(where COMMAND is the command entered in the terminal)

if there is a dash, <COMMAND up to the last dash>
if not found and slash, <COMMAND up to the last slash>
default: <nothing> (seemingly equivalent to look for unprefixed gcc from PATH)

I added a fourth possibility, that will be tried first :
if there is a slash and a dash, then the binary was probably called with it's full name.
we cut the between the last slash and the last dash. That does something like (for COMMAND)
``a/b/c/something-with-dash`` will try with ``something-with-``.
