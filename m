From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python3Packages.mypy-boto3-cognito-idp: init at 1.28.36
Date: Thu, 07 Sep 2023 09:36:35 +0000
Message-ID: <253315.c1709826275@nixpkgs.nixlore.dev>
In-Reply-To: <253315@nixpkgs.nixlore.dev>
References: <253315@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/253315#issuecomment-1709826275
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

At some point we need all 300+ mypy-boto3-* packages as modules are starting to depend on `boto3-stubs` which would pull-in almost all mypy-boto3-*. Thus, collect them make sense from my point of view.

> Are you in general ok with the idea that we have mypy-boto3/default.nix in which we define all mypy-boto3-* packages?

Other packages are loading listings from a separate file. From my point of view, I makes things easier to keep it in `mypy-boto3/default.nix`. One one file to touch.

As long as we are still able to run `nix-update` then I guess we are fine. Even if some manual editing is required to add new entries. Going for a more advanced approach like pulling-in the list of available modules from PyPI which a separate update script seems over-kill at the moment.
