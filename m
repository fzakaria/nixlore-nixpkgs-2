From: "maralorn" <maralorn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] stutter: move overrides into configuration-common.nix
Date: Tue, 04 May 2021 11:03:58 +0000
Message-ID: <121669.c831857863@nixpkgs.nixlore.dev>
In-Reply-To: <121669@nixpkgs.nixlore.dev>
References: <121669@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/121669#issuecomment-831857863
X-GitHub-Login: maralorn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I disagree, this is to get this to build at all (otherwise tests fail).

Yeah, but I thought those were exactly the kind of changes that belong into configuration-nix.nix. Right?

The distinction is: When it is reasonable to expect this override to be necessary for all (especially future) versions of this package, then it should got configuration-nix.nix.

The idea is, that someone could delete the stackage pins, set the hackage pin to something else and clear out configuration-common.nix, but configuration-nix.nix should still roughly apply.
