From: "j-steinbach" <j-steinbach@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Package request: nb
Date: Sat, 18 Dec 2021 21:47:45 +0000
Message-ID: <151138.c997289242@nixpkgs.nixlore.dev>
In-Reply-To: <151138@nixpkgs.nixlore.dev>
References: <151138@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/151138#issuecomment-997289242
X-GitHub-Login: j-steinbach
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I found two "private" packages that already build this:

- https://github.com/brynedwards/nixos-config/blob/87cb58105a6834e1c968d77043c037ad3fe86b95/packages/nb.nix 
- https://github.com/Stupremee/nix/blob/ec3f20c8a408b6874e37dc3de5ab28fa5a403525/pkgs/nb.nix. 

It looks a little bit hacky though, so I will leave this in the hands of experts:

_Note: The below code also includes the ZSH [tab-completion](https://github.com/xwmx/nb/tree/master/etc). There is also one for bash. No idea how to do it with fish._

```nix
(
	stdenv.mkDerivation rec {
		pname = "nb";
		version = "6.7.9";
		commit =  "337ae2af42e39ecb42d8b29d957b8333ae1fb418";
		shortcommit = " 337ae2a";

		src = fetchFromGitHub {
			owner = "xwmx";
			repo = "nb";
#rev = "${version}";
			rev = commit;
			sha256 = "sha256-TCuFRQ5t620dNhGAFT6ux8egLydElHi/wRWMPvp2QZ0=";
		};

		buildInputs = [
			git
				bat
				pandoc
				ripgrep
				ripgrep-all
				exa
#xpdf # BROKEN
				nmap
		];

		prePatch = ''
			rm Makefile
			'';

		installPhase = ''
			install -D ./etc/nb-completion.zsh $out/share/zsh/site-functions/_nb
			mkdir -p $out/bin
			install -D nb $out/bin/nb
			install -D bin/{bookmark,notes} $out/bin/
			'';

		meta = with lib; {
			description = "A command line and local web note‑taking, bookmarking, archiving, and knowledge base application.";
			homepage = "https://xwmx.github.io/nb/";
			platforms = with platforms; linux;
			changelog = "https://github.com/xwmx/nb/releases/tag/${version}";
		};
	}
)
```
