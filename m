From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pypy3: fix sitecustomize
Date: Wed, 28 Jun 2023 08:38:39 +0000
Message-ID: <240187.c1611003704@nixpkgs.nixlore.dev>
In-Reply-To: <240187@nixpkgs.nixlore.dev>
References: <240187@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/240187#issuecomment-1611003704
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> When we upgraded past this version and added Python 3.8 support [1](https://github.com/NixOS/nixpkgs/pull/eec28b8cfd7923a876fb47af8a0459c1a550fd97), the sitePackages value was never updated, leading bootstrapped-pip to fail to build, because wheel was trying to be located in $out/site-packages, when it was actually installed to $out/lib/pypy3.8/site-packages.

It went into a different direction and now is searching for ``$out/lib/pypy3.8/lib/pypy3.8/site-packages``
