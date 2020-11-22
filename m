From: "raboof" <raboof@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] inkscape: add inkcut extension
Date: Sun, 22 Nov 2020 10:14:35 +0000
Message-ID: <98491.rc528312863@nixpkgs.nixlore.dev>
In-Reply-To: <98491.rc527109378@nixpkgs.nixlore.dev>
References: <98491@nixpkgs.nixlore.dev> <98491.rc527109378@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/98491#discussion_r528312863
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

It just silently fails to start when I don't clear the PYTHONPATH when calling from Inkscape...

I've reduced the scope of the hack by moving it from the inkcut wrapper script to the extension. This also makes it more visible, as it's in a clearly-named patch. Still not an entirely satisfying 'solution', but I think it should be sufficient for now.
