From: "timokau" <timokau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] inkscape: add inkcut extension
Date: Thu, 19 Nov 2020 18:32:24 +0000
Message-ID: <98491.rc527109378@nixpkgs.nixlore.dev>
In-Reply-To: <98491.patch.297d1d6b83c9@nixpkgs.nixlore.dev>
References: <98491@nixpkgs.nixlore.dev> <98491.patch.297d1d6b83c9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/98491#discussion_r527109378
X-GitHub-Login: timokau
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

Why? People might set `PYTHONPATH` on purpose, and I imagine this could lead to a very long and frustrating debugging session.
