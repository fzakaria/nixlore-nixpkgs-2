From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: first output from multiple outputs isn't assigned to $out
Date: Wed, 24 Feb 2021 04:53:41 +0000
Message-ID: <190907.c1243510204@nixpkgs.nixlore.dev>
In-Reply-To: <190907@nixpkgs.nixlore.dev>
References: <190907@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/190907#issuecomment-1243510204
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I don't think this is a good idea, because the `out` output is special in that it's name doesn't contribute to the name part of it's store path. Making `$out` defined based on the other would restore the expectation that there is always an output derivation, but break the expectation that the name of that output is the name of the derivation.

Plus, many years on, I think multiple outputs are no longer such a surprise.

---------------

> `set -ue`

This is a Nixpkgs issue, but do note we now do some of that now.
