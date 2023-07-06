From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python310Packages.urllib3: 1.26.14 -> 2.0.3
Date: Thu, 06 Jul 2023 07:31:59 +0000
Message-ID: <241825.c1623137730@nixpkgs.nixlore.dev>
In-Reply-To: <241825@nixpkgs.nixlore.dev>
References: <241825@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/241825#issuecomment-1623137730
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Breaking other packages: Are packages that tightly coupled? Meaning is that a problem for the other packages to eventually fix? Or would need to be part of a PR to make sure to fix the hundreds of other things that don't haven't updated their constraints to urllib3<3 -- any pointers for reading here?

I guess that there are a little over 250 packages present which depends directly on `urllib3`. `urllib3`does semantic versioning as far as I can tell and so many modules declare something like `urllib3 <2.0, >=1.x.x` in their requirements. Unlike PyPI we have only one version of a Python module (there are exceptions but only as a last resort).

Getting widely used modules updated like `urllib3`, `httpx` or `paramiko` updated usually means to get their consumers updated first.

> made it seem like upgrading versions was simple :-)

Those `urllib3` releases didn't contains breaking changes.
