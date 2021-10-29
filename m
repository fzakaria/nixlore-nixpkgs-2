From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pytest-check-hook.sh: delete pytest bytecode after install
Date: Fri, 29 Oct 2021 15:48:20 +0000
Message-ID: <140179.r793205370@nixpkgs.nixlore.dev>
In-Reply-To: <140179@nixpkgs.nixlore.dev>
References: <140179@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/140179#pullrequestreview-793205370
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

This is better added as setupHook to pytest itself. It already has one for removing the cache it creates.
https://github.com/NixOS/nixpkgs/blob/master/pkgs/development/python-modules/pytest/default.nix

edit clarification:

Sometimes you want to use a package without it running its hook, hence setupHook's attached to a derivation aren't always nice to have. Here, there is really no reason not to use it when pytest is used. Therefore I think it should be put there.
