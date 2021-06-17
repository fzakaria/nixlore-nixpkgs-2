From: "RamKromberg" <RamKromberg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: termpdfpy is broken
Date: Thu, 17 Jun 2021 11:44:17 +0000
Message-ID: <126384.c863169292@nixpkgs.nixlore.dev>
In-Reply-To: <126384@nixpkgs.nixlore.dev>
References: <126384@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/126384#issuecomment-863169292
X-GitHub-Login: RamKromberg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

a more minimal example:
`nix-shell -p python39Packages.pymupdf --run 'python -c "import fitz"'`

btw, be sure to try a more recent minor version. the current one is 1.18.14 and fixed a few bugs that might or might not be related.

p.s. the config.h patch seems unrelated: 
`_config.h – (Optional) PyMuPDF’s configuration to control the binary file size. Copy-rename it to /include/mupdf/fitz/config.h. This reduces the size of the PyMuPDF binary extension module to around 11 MB. If omitting this change, that size will be over 30 MB – without impacting functionality.`
[https://pymupdf.readthedocs.io/en/latest/installation.html](https://pymupdf.readthedocs.io/en/latest/installation.html)
