From: "Mathnerd314" <Mathnerd314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Noto Fonts CJK fails to build
Date: Sat, 22 Jan 2022 17:56:09 +0000
Message-ID: <156180.c1019323218@nixpkgs.nixlore.dev>
In-Reply-To: <156180@nixpkgs.nixlore.dev>
References: <156180@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/156180#issuecomment-1019323218
X-GitHub-Login: Mathnerd314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looks like a download error, the fonts built fine locally for me. I would just try rerunning it.

> For full logs, run 'nix log /nix/store/wx4spfncy8jfxirzqr1izj242p3dgywv-source.drv'.

That might be helpful.

But more importantly IMO is that the builds are failing on [Hydra](https://hydra.nixos.org/eval/1739578?filter=noto-fonts-cjk&compare=1739383&full=) due to the Github archive download being too big.  CC @midchildan
Maybe there is some way to limit tar to extracting only the stuff we care about, or we can download only specific files from the repository.
