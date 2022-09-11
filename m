From: "Moredread" <Moredread@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: paperless-ngx: PIL import error when editing documents
Date: Sun, 11 Sep 2022 23:35:23 +0000
Message-ID: <190850.c1243068316@nixpkgs.nixlore.dev>
In-Reply-To: <190850@nixpkgs.nixlore.dev>
References: <190850@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/190850#issuecomment-1243068316
X-GitHub-Login: Moredread
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It looks like it's an issue specific to using the unstable package on the stable release. My guess is that the service config invokes the webserver with stable gunicorn (with gunicorn) but with the unstable paperless package environment, which doesn't mix well (esp. when they both use different Python versions).

See https://github.com/NixOS/nixpkgs/blob/3a0710d12a9cf4dc07812b54f8d9f3a344445ee5/nixos/modules/services/misc/paperless.nix#L285 and https://github.com/NixOS/nixpkgs/blob/3a0710d12a9cf4dc07812b54f8d9f3a344445ee5/nixos/modules/services/misc/paperless.nix#L300
