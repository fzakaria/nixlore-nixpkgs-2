From: "romatthe" <romatthe@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] scummvm: 2.5.1 -> 2.6.1
Date: Fri, 23 Dec 2022 23:52:25 +0000
Message-ID: <206562.rc1056691588@nixpkgs.nixlore.dev>
In-Reply-To: <206562.rc1055076921@nixpkgs.nixlore.dev>
References: <206562@nixpkgs.nixlore.dev> <206562.rc1055076921@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/206562#discussion_r1056691588
X-GitHub-Login: romatthe
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/scummvm/default.nix b/pkgs/games/scummvm/default.nix
> @@ -1,15 +1,17 @@
> [...]
> -  version = "2.5.1";
> +  version = "2.6.1";
>  
> -  src = fetchurl {
> -    url = "http://scummvm.org/frs/scummvm/${version}/${pname}-${version}.tar.xz";
> -    sha256 = "sha256-n9jbOORFYUS/jDTazffyBOdfGOjkSOwBzgjOgmoDXwE=";
> +  src = fetchFromGitHub {
> +    owner = "${pname}";

Fixed again. May I ask why `repo = pname` is not preferred? I see the use of this idiom throughout all of nixpkgs. Surely the repo name _is_ a product of `pname`? Just asking so I get it right next time.
