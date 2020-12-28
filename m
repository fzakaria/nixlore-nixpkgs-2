From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.pytest: remove unreproducible test artifacts from output
Date: Mon, 28 Dec 2020 20:18:55 +0000
Message-ID: <107825.c751851763@nixpkgs.nixlore.dev>
In-Reply-To: <107825@nixpkgs.nixlore.dev>
References: <107825@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/107825#issuecomment-751851763
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> How do these .pyc files differ from other .pyc files produced in other python packages? Why are these reproducible?

pytest generates its own bytecode. I tried once with our hook to remove theirs and generature it using Python's own, but that did not work.

I'd prefer not to disable the tests, and remove the generates bytecode instead.
