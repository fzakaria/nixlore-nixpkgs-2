From: "chillcicada" <chillcicada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] lxgw-{wenkai{,-tc,-screen},neoxihei}: remove to be replaced by lxgw-fonts
Date: Mon, 16 Feb 2026 04:24:47 +0000
Message-ID: <471872.c3906360967@nixpkgs.nixlore.dev>
In-Reply-To: <471872@nixpkgs.nixlore.dev>
References: <471872@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/471872#issuecomment-3906360967
X-GitHub-Login: chillcicada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20260216042447.qVcx8OePlR114lYZn3aAxSEDMo8-shaczXXxi_H4rCk@z>

> Is it even allowed to move out of pkgs/by-name?

Initially, I placed it under pkgs/by-name, but following the approach of maple-mono and nerd-fonts, I placed it under pkgs/data/fonts. If needed, it can also be moved back to pkgs/by-name.

> Not sure if `ttf` is a good name as both seems to install ttf files.

The field "format" may not be entirely accurate. Initially, it was designed for the woff{,2} files of bright{,-code}, but these only exist in the source tree and are not distributed in releases, so no further refinement is made in this regard.

The existing font sources are either single ttf files or compressed archives containing multiple ttf files. The extraction and construction are determined based on the suffix of font sources. Therefore, field "format" has been changed to "suffix" (and "tarball" has been changed to "tar.gz") to make the intention clearer.
