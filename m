From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/qemu-vm: sanitize generated environment variable name
Date: Mon, 11 Apr 2022 08:45:26 +0000
Message-ID: <168030.r937663507@nixpkgs.nixlore.dev>
In-Reply-To: <168030@nixpkgs.nixlore.dev>
References: <168030@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/168030#pullrequestreview-937663507
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

> Not sure this is the cleanest way to do this - open to suggestions

It seems like this gets the job done, so I'll merge this a hotfix first.

It would be nice to turn this into a `lib` function similar to `sanitizeDerivationName`.
Performance doesn't matter for this case, but for a `lib` function it seems like a good idea to improve it a bit. You can apply some of the same techniques.
 - optimize the common case of no replacements, so you don't have to reassemble the string
 - use a regex, which gets compiled into something fairly quick behind the scenes
 - add a test (`lib/tests/misc.nix`)

Reviewed-by: roberth <roberth@users.noreply.github.com>
