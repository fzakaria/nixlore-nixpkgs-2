From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3.pkgs: fix splice through unsupported hosts
Date: Sat, 28 Jan 2023 17:13:30 +0000
Message-ID: <212832.c1407442938@nixpkgs.nixlore.dev>
In-Reply-To: <212832@nixpkgs.nixlore.dev>
References: <212832@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/212832#issuecomment-1407442938
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I would love to know why that equality check is there.

To avoid mixing Python packages of different interpreter versions.

Applications don't provide a module and so we stop recursing. We also stop recursing when we encounter a Python module but it is not for the same interpreter. The idea here is that, when we would use this with `NIX_PYTHONPATH`, we can have different Python versions in the same build not affecting one another.
