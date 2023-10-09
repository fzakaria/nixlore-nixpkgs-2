From: "l0b0" <l0b0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: python38.pkgs.numpy
Date: Mon, 09 Oct 2023 02:07:22 +0000
Message-ID: <256939.c1752257368@nixpkgs.nixlore.dev>
In-Reply-To: <256939@nixpkgs.nixlore.dev>
References: <256939@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/256939#issuecomment-1752257368
X-GitHub-Login: l0b0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

[NumPy 1.25.1 does not support Python < 3.9](https://github.com/numpy/numpy/releases/tag/v1.25.1), so I believe this should be as simple as changing [`disabled = pythonOlder "3.7";`](https://github.com/l0b0/nixpkgs/blob/f723b546999fd38444e950dd33f2ae65278c1ea7/pkgs/development/python-modules/numpy/default.nix#L46) to `disabled = pythonOlder "3.9";`. [Done](https://github.com/NixOS/nixpkgs/pull/259892)
