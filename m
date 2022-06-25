From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] watchfiles: substitute version for distinfo
Date: Sat, 25 Jun 2022 10:34:31 +0000
Message-ID: <178900.rc906666380@nixpkgs.nixlore.dev>
In-Reply-To: <178900.patch.2eb822bc6531@nixpkgs.nixlore.dev>
References: <178900@nixpkgs.nixlore.dev> <178900.patch.2eb822bc6531@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/178900#discussion_r906666380
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/watchfiles/default.nix b/pkgs/development/python-modules/watchfiles/default.nix
> @@ -60,6 +60,10 @@ buildPythonPackage rec {
>      cd tests
>    '';
>  
> +  postUnpack = ''
> +    substituteInPlace source/watchfiles/version.py --replace "VERSION = '0.0.dev0'" "VERSION = '${version}'"

At first glance it looks like that with an update to [0.15.0](https://github.com/samuelcolvin/watchfiles/releases/tag/v0.15.0) this would not be needed.
