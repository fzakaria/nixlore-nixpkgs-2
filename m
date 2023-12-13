From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] geos: fetch source code from GitHub
Date: Wed, 13 Dec 2023 11:36:49 +0000
Message-ID: <255970.c1853755197@nixpkgs.nixlore.dev>
In-Reply-To: <255970@nixpkgs.nixlore.dev>
References: <255970@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/255970#issuecomment-1853755197
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I think, I have at least one more reason to fetch source from GitHub - tools like `github:Mic92/nix-update` don't work with `download.osgeo.org`.

The standard option is [`passthru.updateScript`](https://nixos.org/manual/nixpkgs/stable/#var-passthru-updateScript). You can easily use `pkgs.directoryListingUpdater` for this.

But in the end, the acceptability of GitHub-generated tarballs by upstream is what matters. I have encountered several projects that did not want to support packages built from anything other than the official tarballs but, if GEOS team does not mind, using GitHub generated tarballs will be fine as well.
