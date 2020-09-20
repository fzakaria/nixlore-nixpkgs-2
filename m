From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] isso: build from master
Date: Sun, 20 Sep 2020 15:27:50 +0000
Message-ID: <97717.rc491702212@nixpkgs.nixlore.dev>
In-Reply-To: <97717.patch.ff40f8b25b80@nixpkgs.nixlore.dev>
References: <97717@nixpkgs.nixlore.dev> <97717.patch.ff40f8b25b80@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/97717#discussion_r491702212
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/isso/default.nix b/pkgs/servers/isso/default.nix
> @@ -1,26 +1,32 @@
> [...]
> +with python3Packages; buildPythonApplication rec {
>  
> -with python2.pkgs; buildPythonApplication rec {
>    pname = "isso";
> -  version = "0.12.2";
> +  # Can not use 0.12.2 because of:
> +  # https://github.com/posativ/isso/issues/617
> +  version = "master";

common convention is to use `unstable-YYYY-MM-DD` where the date is taken from the day of the commit. :)
