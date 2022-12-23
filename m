From: "peterhoeg" <peterhoeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] scummvm: 2.5.1 -> 2.6.1
Date: Fri, 23 Dec 2022 04:00:34 +0000
Message-ID: <206562.rc1056021372@nixpkgs.nixlore.dev>
In-Reply-To: <206562.rc1055076921@nixpkgs.nixlore.dev>
References: <206562@nixpkgs.nixlore.dev> <206562.rc1055076921@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/206562#discussion_r1056021372
X-GitHub-Login: peterhoeg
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

I'd do the `repo` as well for the same reason. Additionally, we really should be using `hash` instead of `sha256`, so this is what I would make it look like:
```nix
{
  src = fetchFromGitHub {
    owner = "scummvm";
    repo = "scummvm";
    rev = "v${version}";
    hash = "sha256-fqMMdHBVcXLsBDWxXH9UKXwfvlyIVbRsIPmrYqPGQ+g=";
  };
}
```
