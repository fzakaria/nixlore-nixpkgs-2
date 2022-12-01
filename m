From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] flake/nixosSystem: pass the final lib to eval-config.nix
Date: Thu, 01 Dec 2022 21:23:13 +0000
Message-ID: <160459.c1334462560@nixpkgs.nixlore.dev>
In-Reply-To: <160459@nixpkgs.nixlore.dev>
References: <160459@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/160459#issuecomment-1334462560
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This looks innocent, but it is a significant shift in what `lib` means.

Currently:

`nixpkgsFlake.lib`: all the functions (and more) that the flake needs to expose, merged in with the Nixpkgs function library
`lib` module argument: the Nixpkgs function library

After this:

`nixpkgsFlake.lib`: the better of the two `lib`s that includes NixOS functions and possibly more
`lib` module argument: who knows

So this doesn't look like an unambiguous improvement.
