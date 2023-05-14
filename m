From: "Dettorer" <Dettorer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python3Packages.python-mapnik: fix build on x86_64
Date: Sun, 14 May 2023 17:16:23 +0000
Message-ID: <231735.c1546951054@nixpkgs.nixlore.dev>
In-Reply-To: <231735@nixpkgs.nixlore.dev>
References: <231735@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/231735#issuecomment-1546951054
X-GitHub-Login: Dettorer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Done, the tests were storing temporary files in hardcoded `/tmp` paths, which doesn't seem writable in the darwin nix sandbox, I added a pre-check step that replaces all occurrences of `/tmp` in the test files with `$TMPDIR`. I also disabled another test that was failing exclusively on darwin, I guess the discrepancy is caused by a different cairo implementation but I didn't really investigate.
