From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ostinato: fix desktop file
Date: Fri, 27 May 2022 16:53:31 +0000
Message-ID: <174610.rc883785358@nixpkgs.nixlore.dev>
In-Reply-To: <174610.rc883773292@nixpkgs.nixlore.dev>
References: <174610@nixpkgs.nixlore.dev> <174610.rc883773292@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/174610#discussion_r883785358
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/ostinato/default.nix b/pkgs/applications/networking/ostinato/default.nix
> @@ -21,31 +22,34 @@ mkDerivation rec {
> [...]
>      name          = "ostinato";
>      desktopName   = "Ostinato";
>      genericName   = "Packet/Traffic Generator and Analyzer";
>      comment       = "Network packet and traffic generator and analyzer with a friendly GUI";
>      categories    = [ "Network" ];
>      startupNotify = true;
> -    exec          = "$out/bin/ostinato";
> +    exec          = "@out@/bin/ostinato";

That won't work because `placeholder "out"` would refer to the output of the desktop item.
