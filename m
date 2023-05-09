From: "necauqua" <necauqua@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/nginx: add recommended brotli settings
Date: Tue, 09 May 2023 16:47:02 +0000
Message-ID: <188002.c1540523055@nixpkgs.nixlore.dev>
In-Reply-To: <188002@nixpkgs.nixlore.dev>
References: <188002@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/188002#issuecomment-1540523055
X-GitHub-Login: necauqua
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Now `application/javascript` has been moved to `text/javascript`.

> > Per [IETF RFC 9239](https://www.ietf.org/rfc/rfc9239.pdf) text/javascript is now standard and application/javascript is now considered obsolete.

Well all I'm saying is that the (more or less) default nix nginx configuration currently does not compress .js files if you enable the recommended compression setting - as nginx (by default with the current nix setup) sees .js files as having the `application/javascript` mime type.

Guessing that to comply with this obsoletion from the linked RFC nginx should now recognize (and serve in the Content-Type header) this new `text/javascript` mime type for js files, but without extra hoops it does not 🤷

Ideally for backwards compatibility and whatnot I'd personally just leave `application/javascript` in that list as it doesn't hurt in any way, but that's whatever.
