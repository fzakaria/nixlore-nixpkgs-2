From: "panicgh" <panicgh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fmt_9: init at 9.0.0
Date: Wed, 31 Aug 2022 20:02:10 +0000
Message-ID: <187482.c1233365165@nixpkgs.nixlore.dev>
In-Reply-To: <187482@nixpkgs.nixlore.dev>
References: <187482@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/187482#issuecomment-1233365165
X-GitHub-Login: panicgh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ok, now I'm trying to satisfy both sides: I reintroduced `fmt_9` and made an `fmt_latest = fmt_9` alias.

New packages can start using `fmt_latest`. Then later, someone makes a new PR for 

- going through all packages with `fmt` and pin them in `.overrides` to `fmt = fmt_(7|8|9|latest)` (similar to #89731)
- point `fmt = fmt_(9|latest)` in all-packages.nix
- remove `fmt_latest` and replace every usage with `fmt` or remove the override
