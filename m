From: "klemensn" <klemensn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] rmview: fix missing wrapper
Date: Mon, 13 Jun 2022 11:59:18 +0000
Message-ID: <175589.rc895635824@nixpkgs.nixlore.dev>
In-Reply-To: <175589.patch.0caf6539a427@nixpkgs.nixlore.dev>
References: <175589@nixpkgs.nixlore.dev> <175589.patch.0caf6539a427@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/175589#discussion_r895635824
X-GitHub-Login: klemensn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/remarkable/rmview/default.nix b/pkgs/applications/misc/remarkable/rmview/default.nix
> @@ -18,6 +18,10 @@ python3Packages.buildPythonApplication rec {
>      pyrcc5 -o src/rmview/resources.py resources.qrc
>    '';
>  
> +  preFixup = ''
> +    wrapQtApp "$out/bin/rmview"

This wraps the already existent python wrapper and multiple wrapping should be avoided.
You should be able to add `qtWrapperArgs` to what the python wrapper uses, or vice versa (I have no experience with python nixpkgs).
