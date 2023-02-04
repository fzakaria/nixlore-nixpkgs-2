From: "jfly" <jfly@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: mycli build failes on automated tests
Date: Sat, 04 Feb 2023 04:54:05 +0000
Message-ID: <211415.c1416661382@nixpkgs.nixlore.dev>
In-Reply-To: <211415@nixpkgs.nixlore.dev>
References: <211415@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/211415#issuecomment-1416661382
X-GitHub-Login: jfly
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I dug into this and it looks like a legit bug with mycli (or at least its test suite). I filed this issue upstream: https://github.com/dbcli/mycli/issues/1103.

I'm fairly new to the nix ecosystem, and I'm not sure what the fix here should be. A couple ideas:

1. We could downgrade sqlparse to 0.4.2 (this sort of feels like the tail wagging the dog).
2. Disable tests for this package.
3. Rework the `checkPhase` to add a `-k 'not test_auto_escaped_col_names'` so we skip this one problematic test.
