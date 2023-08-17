From: "xworld21" <xworld21@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/13] [WIP] texlive: change TeX Live packages into attribute sets instead of lists
Date: Thu, 17 Aug 2023 20:14:54 +0000
Message-ID: <249803.c1682914746@nixpkgs.nixlore.dev>
In-Reply-To: <249803@nixpkgs.nixlore.dev>
References: <249803@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/249803#issuecomment-1682914746
X-GitHub-Login: xworld21
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @xworld21 Is there a plan for backwards compatibility or a migration of user configs?

Not yet... this should still understand packages created as `{ tlType = ...; pkgs = [ ... ]; }`, but supporting `pkgFilter` is quite tricky. I'll have to tweak the implementation (around `pkgList = { ... }`) until it works. The ideal target is to have 23.11 release with a fully functioning `texlive.combine` which emits a deprecation warning.
