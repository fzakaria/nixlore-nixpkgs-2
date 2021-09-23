From: "risicle" <risicle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fly: 7.4.0 -> 7.5.0
Date: Thu, 23 Sep 2021 18:20:39 +0000
Message-ID: <138909.c926049146@nixpkgs.nixlore.dev>
In-Reply-To: <138909@nixpkgs.nixlore.dev>
References: <138909@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/138909#issuecomment-926049146
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`fly` is just the cli client for concourse. Ultimately we're not deciding the actual concourse version anyone runs.

Honestly it's a bit of an odd situation, because `fly` refuses to make any mutating changes to a concourse with a mismatched minor version number. It actually provides a `fly sync` command to download a new replacement binary of the right version _from_ the concourse instance, which makes me feel a little sick honestly but anyway.. the result is that the "version" that we choose to ship doesn't matter that much, because a heavy concourse user is continually having to use a version-overridden derivation  matching the current concourse instance they're trying to interact with. Or be sloppy and just use `fly sync`.
