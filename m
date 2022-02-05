From: "reedriley" <reedriley@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] opensnitch, opensnitch-ui: 1.4.3 -> 1.5.0
Date: Sat, 05 Feb 2022 16:15:41 +0000
Message-ID: <158107.rc800072797@nixpkgs.nixlore.dev>
In-Reply-To: <158107.rc799928027@nixpkgs.nixlore.dev>
References: <158107@nixpkgs.nixlore.dev> <158107.rc799928027@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/158107#discussion_r800072797
X-GitHub-Login: reedriley
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/networking/opensnitch/ui.nix b/pkgs/tools/networking/opensnitch/ui.nix
> @@ -48,6 +50,8 @@ python3Packages.buildPythonApplication rec {
>    dontWrapQtApps = true;
>    makeWrapperArgs = [ "\${qtWrapperArgs[@]}" ];
>  
> +  doCheck = false; # checks fail for now

I think _all_ the tests for opensnitch-ui are currently sandbox-incompatible.  At least; that was the impression I got from their failures when I ran them outside an X session by hand.
