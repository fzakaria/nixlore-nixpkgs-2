From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: tests/plotinus, or NixOS environment variables can not be merged
Date: Wed, 16 Jun 2021 08:53:31 +0000
Message-ID: <122244.c862180199@nixpkgs.nixlore.dev>
In-Reply-To: <122244@nixpkgs.nixlore.dev>
References: <122244@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/122244#issuecomment-862180199
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The systemd-like approach requires that all definition sites agree that it's going to be mergeable, by defining a list. This is error prone.

Using an RFC42-style submodule we can move this decision to the option declaration where the intent is clear and definitions can not break the merging.
It has the added benefit of supporting space-separated environment variables like `NIX_PROFILES` and we don't have to implement any new merging functions (again, error prone)
Having documented environment variables is also pretty neat imo.
