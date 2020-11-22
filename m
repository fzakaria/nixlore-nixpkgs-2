From: "iblech" <iblech@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: texlive.combine results in non-reproducible derivation
Date: Sun, 22 Nov 2020 20:56:00 +0000
Message-ID: <102917.c731845833@nixpkgs.nixlore.dev>
In-Reply-To: <102917@nixpkgs.nixlore.dev>
References: <102917@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/102917#issuecomment-731845833
X-GitHub-Login: iblech
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thank you for spotting and reporting this! There seem to be three issues:

1. File names in the `ls-R` files are not sorted (should be easily fixable)
2. `.log` files contain timestamps (easily fixable: I believe that these files are not required anyway)
3. Changes in the binary `.fmt` files (I don't know about these)

How does Debian solve these issues?

Edit: Regarding issue 1, it appears that `mktexlsr.pl` supports an undocumented option `--sort` which does the trick. Hence issue 1 might be solved if we add this flag [here](https://github.com/NixOS/nixpkgs/blob/master/pkgs/tools/typesetting/tex/texlive/combine.nix#L202).
