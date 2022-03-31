From: "cole-h" <cole-h@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lib/types: addCheckDesc: init
Date: Thu, 31 Mar 2022 15:30:24 +0000
Message-ID: <166336.c1084750319@nixpkgs.nixlore.dev>
In-Reply-To: <166336@nixpkgs.nixlore.dev>
References: <166336@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/166336#issuecomment-1084750319
X-GitHub-Login: cole-h
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ha ha :P

I'd prefer to keep the canonical type description but have an addendum so that it's easier to search for in e.g. the generated `configuration.nix.5` manpage. Not a terribly strong reason, but...

I wouldn't be opposed to also adding an `addCheckWith` as you've described and implementing `addCheckDesc` (would `addCheckDescription` make you happier?) in terms of that, but it's difficult to communicate that the description is that of the attached check, and not of the type itself, otherwise -- i.e., I'd expect `addCheckWith { description = "lol"; }` to _set_ the `description`, but I want `addCheckDesc "lol"` to _augment_ the `description`.
