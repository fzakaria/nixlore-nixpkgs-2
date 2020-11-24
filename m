From: "timokau" <timokau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] inkscape: add inkcut extension
Date: Tue, 24 Nov 2020 17:53:53 +0000
Message-ID: <98491.rc529768971@nixpkgs.nixlore.dev>
In-Reply-To: <98491.rc527109378@nixpkgs.nixlore.dev>
References: <98491@nixpkgs.nixlore.dev> <98491.rc527109378@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/98491#discussion_r529768971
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

Great :) I'm wondering why our `PYTHONPATH` includes the inkscape extension directory. Apparently this is not normal, since otherwise upstream would have discovered the issue earlier. But that's getting out of scope for this PR.

Thank you for investigating!
