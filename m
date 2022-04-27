From: "raboof" <raboof@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] postrunner: init at 1.0.5
Date: Wed, 27 Apr 2022 09:46:25 +0000
Message-ID: <113317.rc859598448@nixpkgs.nixlore.dev>
In-Reply-To: <113317.rc859565128@nixpkgs.nixlore.dev>
References: <113317@nixpkgs.nixlore.dev> <113317.rc859565128@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/113317#discussion_r859598448
X-GitHub-Login: raboof
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/postrunner/default.nix b/pkgs/applications/misc/postrunner/default.nix
> @@ -0,0 +1,21 @@
> [...]
> +    simple-execution = callPackage ./tests.nix { };
> +  };
> +
> +
> +  meta = with lib; {
> +    description = "PostRunner is an application to manage FIT files produced by Garmin products";
> +    homepage    = "https://github.com/scrapper/postrunner.git";
> +    license     = licenses.gpl2Plus;

> Do you now how can get a definitive answer?

I think the license text is pretty clear: https://github.com/scrapper/postrunner/blob/master/COPYING#L242

> If the Program specifies a version number of this License which applies to it and "any later version", you have the option of following the terms and conditions either of that version or of any later version published by the Free Software Foundation.  If the Program does not specify a version number of this License, you may choose any version ever published by the Free Software Foundation.

So AFAICS that confirms that, since they do specify 'version 2' but don't specify 'or any later version', we should interpret that as `gpl2Only`.
