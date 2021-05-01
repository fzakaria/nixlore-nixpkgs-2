From: "evils" <evils@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] liquidctl: 1.5.1 -> 1.6.1; fix build and polish package a bit
Date: Sat, 01 May 2021 18:01:27 +0000
Message-ID: <121402.rc624543718@nixpkgs.nixlore.dev>
In-Reply-To: <121402.rc624538995@nixpkgs.nixlore.dev>
References: <121402@nixpkgs.nixlore.dev> <121402.rc624538995@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/121402#discussion_r624543718
X-GitHub-Login: evils
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/i2c-tools/default.nix b/pkgs/os-specific/linux/i2c-tools/default.nix
> @@ -1,12 +1,18 @@
> [...]
>    pname = "i2c-tools";
>    version = "4.2";
>  
> -  src = fetchurl {
> -    url = "https://www.kernel.org/pub/software/utils/i2c-tools/${pname}-${version}.tar.xz";
> -    sha256 = "1mmc1n8awl3winyrp1rcxg94vjsx9dc1y7gj7y88blc2f2ydmwip";
> +  src = fetchgit {
> +    url = "https://git.kernel.org/pub/scm/utils/i2c-tools/i2c-tools.git";

i tried an arbitrary commit because i found it easier to blame the source than to go about packaging properly
hardly a good reason :P

though i also have the impression it's easier to switch to another source like this
(no need to change the rev and hash)

i seem to have a general preference for git sources, but give the word and i'll switch it back
