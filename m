From: "RaitoBezarius" <RaitoBezarius@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/nginx: add recommended brotli settings
Date: Wed, 10 May 2023 09:36:15 +0000
Message-ID: <188002.c1541790607@nixpkgs.nixlore.dev>
In-Reply-To: <188002@nixpkgs.nixlore.dev>
References: <188002@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/188002#issuecomment-1541790607
X-GitHub-Login: RaitoBezarius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > Now `application/javascript` has been moved to `text/javascript`.
> 
> > > Per [IETF RFC 9239](https://www.ietf.org/rfc/rfc9239.pdf) text/javascript is now standard and application/javascript is now considered obsolete.
> 
> Well all I'm saying is that the (more or less) default nix nginx configuration currently does not compress .js files if you enable the recommended compression setting - as nginx (by default with the current nix setup) sees .js files as having the `application/javascript` mime type.
> 
> Guessing that to comply with this obsoletion from the linked RFC nginx should now recognize (and serve in the Content-Type header) this new `text/javascript` mime type for js files, but without extra hoops it does not shrug
> 
> Ideally for backwards compatibility and whatnot I'd personally just leave `application/javascript` in that list as it doesn't hurt in any way, but that's whatever.

You asked why, I just explained why. :)

Now, on the expected results side, the whole problem also is that we do not have NixOS tests for compression and MIME types wrt to NGINX.

So everytime this will happens because we are blindfolded on those changes, the solution, is thus, to PR new NixOS tests :).
