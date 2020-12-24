From: "3noch" <3noch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Patch python-gnupg to fix tests on aarch64
Date: Thu, 24 Dec 2020 01:53:58 +0000
Message-ID: <107418.rc548347021@nixpkgs.nixlore.dev>
In-Reply-To: <107418.rc548088522@nixpkgs.nixlore.dev>
References: <107418@nixpkgs.nixlore.dev> <107418.rc548088522@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/107418#discussion_r548347021
X-GitHub-Login: 3noch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/python-gnupg/default.nix b/pkgs/development/python-modules/python-gnupg/default.nix
> @@ -1,16 +1,25 @@
> [...]
>  
>    src = fetchPypi {
>      inherit pname version;
>      sha256 = "3aa0884b3bd414652c2385b9df39e7b87272c2eca1b8fcc3089bc9e58652019a";
>    };
>  
> +  patches = [
> +  ] ++ stdenv.lib.optionals (let cutoff = "0.4.6"; in version == cutoff || stdenv.lib.versionOlder version cutoff) [

I didn't want to presume what the next version number would be. If he chooses 0.4.6.1 then this won't work.
