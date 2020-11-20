From: "raboof" <raboof@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] inkscape: add inkcut extension
Date: Fri, 20 Nov 2020 10:26:11 +0000
Message-ID: <98491.rc527595749@nixpkgs.nixlore.dev>
In-Reply-To: <98491.rc527109378@nixpkgs.nixlore.dev>
References: <98491@nixpkgs.nixlore.dev> <98491.rc527109378@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/98491#discussion_r527595749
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

Thanks for the review!

Inkcut starts fine from the commandline, but didn't start when invoked from the inkcut extension. This fixed that, so apparently there's something on the PYTHONPATH passed along via Inkscape that conflicts with what inkcut expects.

I'll try to dig a bit deeper to document exactly what causes the conflict, and if I don't see a way to resolve the conflict perhaps see if we can clear the PYTHONPATH in the extension instead of in inkcut's main wrapper.
