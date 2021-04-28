From: "sveitser" <sveitser@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.black: 20.8b1 -> 21.4b2
Date: Wed, 28 Apr 2021 13:58:05 +0000
Message-ID: <120684.c828477990@nixpkgs.nixlore.dev>
In-Reply-To: <120684@nixpkgs.nixlore.dev>
References: <120684@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/120684#issuecomment-828477990
X-GitHub-Login: sveitser
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Could it be that they are writting into a write only directory?

Yes. I think the problem is that the `get_sources` function here https://github.com/psf/black/blob/04fd4432f6c6007e419d7174930569a75ea60fed/src/black/__init__.py#L618 doesn't return any paths for these two test cases. As a result black just exits with "nothing to do" and the lock method of the manager is also never called.
