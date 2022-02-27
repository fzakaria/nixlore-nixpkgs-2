From: "drmrcol" <drmrcol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `emacsPackages.map` fails due to hash mismatch
Date: Sun, 27 Feb 2022 09:58:42 +0000
Message-ID: <161544.c1053446449@nixpkgs.nixlore.dev>
In-Reply-To: <161544@nixpkgs.nixlore.dev>
References: <161544@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/161544#issuecomment-1053446449
X-GitHub-Login: drmrcol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I'm not sure what do you mean by "tip of master should be injected onto the release", but I'm pretty sure that the documentation does not mean to merge master onto release branch.

The idea is that a problem detected on a release branch propagates to the master. Therefore, we fix it in master and cherry-pick it to release.

However by some reason it didn't work here...
Now after a night of sleep I am less relapse.

> (which should btw not happen, but that's another issue). 

A very important one nonetheless.
(Maybe something happened at upstream `emacs.pkgs.map` project)

------------

https://github.com/NixOS/nixpkgs/pull/162109

https://github.com/NixOS/nixpkgs/blob/11264a390b197b80edeffac6f20e582f3ea318bd/pkgs/applications/editors/emacs/elisp-packages/elpa-generated.nix#L2339
It should work now...
