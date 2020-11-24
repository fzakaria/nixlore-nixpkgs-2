From: "raboof" <raboof@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] inkscape: add inkcut extension
Date: Tue, 24 Nov 2020 14:58:21 +0000
Message-ID: <98491.rc529609417@nixpkgs.nixlore.dev>
In-Reply-To: <98491.rc527109378@nixpkgs.nixlore.dev>
References: <98491@nixpkgs.nixlore.dev> <98491.rc527109378@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/98491#discussion_r529609417
X-GitHub-Login: raboof
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/inkcut/default.nix b/pkgs/applications/misc/inkcut/default.nix
> @@ -43,7 +62,19 @@ buildPythonApplication rec {
>    ];
>  
>    dontWrapQtApps = true;
> -  makeWrapperArgs = [ "\${qtWrapperArgs[@]}" ];
> +  makeWrapperArgs = [
> +    "\${qtWrapperArgs[@]}"
> +    "--unset PYTHONPATH"

Figured it out!

The PYTHONPATH contained the Inkscape extension directory, which contained an 'inkcut.py' with some extension utilities. When running inkcut from the extension, it would find that `inkcut` instead of the application itself...

Proposed renaming the utilities file upstream in https://github.com/inkcut/inkcut/pull/292, included that patch here for now.
