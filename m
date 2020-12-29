From: "rb2k" <rb2k@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: bash-completion: can't be unpacked/built on macOS because of filenames
Date: Tue, 29 Dec 2020 15:50:23 +0000
Message-ID: <107768.c752131222@nixpkgs.nixlore.dev>
In-Reply-To: <107768@nixpkgs.nixlore.dev>
References: <107768@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/107768#issuecomment-752131222
X-GitHub-Login: rb2k
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

To get back to the 'macOS' matter at hand:

> > I think the problem is that I haven't found an easy way to do that with the existing fetchfromGithub() call. Having the ability to delete things before it creates the hash would be interesting.
> 
> you can.
> 
> I was about to make a PR:
> 
> ```
> diff --git a/pkgs/shells/bash/bash-completion/default.nix b/pkgs/shells/bash/bash-completion/default.nix
> index 5fda5704812..5a1c7da6e48 100644
> --- a/pkgs/shells/bash/bash-completion/default.nix
> +++ b/pkgs/shells/bash/bash-completion/default.nix
> @@ -15,7 +15,12 @@ stdenv.mkDerivation rec {
>      owner = "scop";
>      repo = "bash-completion";
>      rev = version;
> -    sha256 = "0m3brd5jx7w07h8vxvvcmbyrlnadrx6hra3cvx6grzv6rin89liv";
> +    sha256 = "0kmz33aac846pwymq54714n1g02awnm9crl9svn05zbsmch3j5h7";
> +    # fix sha for macOS by removing unicode files
> +    extraPostFetch = ''
> +      rm -r $out/test/fixtures/_filedir
> +      rm $out/test/fixtures/_get_cword/ääää§
> +    '';
>    };
> ```
> 
> but the issue is the case insensitive part...

@jonringer Oh, "extraPostFetch" is neat! I don't think we are running any of the tests as part of the build at the moment.
For now: What do you think is better:

1. Just rm'ing the whole tests directory via extraPostFetch 
2. Doing what the PR currently does (taking a checksum of the tarball and letting it extract in whatever way it feels like)

I think ultimately it'll do the same thing, so I don't have strong feelings about either :)
