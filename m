From: "poelzi" <poelzi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] Use wrapQtApp in puddletag
Date: Fri, 08 Jan 2021 21:01:01 +0000
Message-ID: <103093.rc554188897@nixpkgs.nixlore.dev>
In-Reply-To: <103093.rc552045453@nixpkgs.nixlore.dev>
References: <103093@nixpkgs.nixlore.dev> <103093.rc552045453@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/103093#discussion_r554188897
X-GitHub-Login: poelzi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/puddletag/default.nix b/pkgs/applications/audio/puddletag/default.nix
> @@ -24,6 +27,11 @@ python3Packages.buildPythonApplication rec {
>  
>    dontStrip = true;  # we are not generating any binaries
>  
> +  postFixup = ''
> +    wrapPythonPrograms
> +    wrapQtApp $out/bin/puddletag

fixed. I consider myself a novice in writing nix expressions.
