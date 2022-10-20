From: "bcdarwin" <bcdarwin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] r-modules: update misleading checkPhase
Date: Thu, 20 Oct 2022 05:02:02 +0000
Message-ID: <188522.c1284928130@nixpkgs.nixlore.dev>
In-Reply-To: <188522@nixpkgs.nixlore.dev>
References: <188522@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/188522#issuecomment-1284928130
X-GitHub-Login: bcdarwin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

So after looking into this a bit more it seems like calling [`testthat::test_{local,package}`](https://testthat.r-lib.org/reference/test_dir.html) might be the way to go.  `testthat` has a number of dependencies -- not sure how it compares to `pytest` but at least less than full `devtools`.

I'll try to create a check hook or default checkPhase using it and see what happens.
