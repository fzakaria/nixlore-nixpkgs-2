From: "viric" <viric@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tribler: 7.4.4 -> 7.10.0
Date: Mon, 26 Jul 2021 21:36:42 +0000
Message-ID: <128145.rc676961607@nixpkgs.nixlore.dev>
In-Reply-To: <128145.rc659191551@nixpkgs.nixlore.dev>
References: <128145@nixpkgs.nixlore.dev> <128145.rc659191551@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/128145#discussion_r676961607
X-GitHub-Login: viric
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
> @@ -9030,6 +9038,10 @@ in {
>  
>    weasyprint = callPackage ../development/python-modules/weasyprint { };
>  
> +  webargs = callPackage ../development/python-modules/webargs { };
> +
> +  webargs5 = callPackage ../development/python-modules/webargs/5.nix { };

I tried again to run the webargs 5 tests, and I reached the point until they run but one fails: webapp2 related. Because of a python3 problem with webapp2 that is what makes webapp2 have doCheck=false too.

So do I really have to put apispec, aiohttp-apispec and webargs5 within the tribler expression, at the end, to get this merged?
