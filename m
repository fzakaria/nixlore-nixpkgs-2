From: "colemickens" <colemickens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: paperless: hardcoding ADMIN_{USER,PASSWORD} doesn't seem to work
Date: Thu, 17 Aug 2023 17:50:39 +0000
Message-ID: <249767.c1682717487@nixpkgs.nixlore.dev>
In-Reply-To: <249767@nixpkgs.nixlore.dev>
References: <249767@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/249767#issuecomment-1682717487
X-GitHub-Login: colemickens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Indeed, it appears that the module only auto creates the super user if `passwordFile` option is used:

https://github.com/NixOS/nixpkgs/blob/2c5cd54460ec4460a31c4ce125f355142e6b3f7c/nixos/modules/services/misc/paperless.nix#L267-L277

This is probably appropriate to encourage a more secure usage of paperless, but maybe there's a bit of guidance that could be better offered in documentation.
