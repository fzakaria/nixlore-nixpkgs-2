From: "trofi" <trofi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python3Packages.aiohttp: 3.7.4.post0 -> 3.8.0
Date: Mon, 13 Dec 2021 22:06:01 +0000
Message-ID: <145602.c992952375@nixpkgs.nixlore.dev>
In-Reply-To: <145602@nixpkgs.nixlore.dev>
References: <145602@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/145602#issuecomment-992952375
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Noticed `python3Packages.ircrobots` build failure on `master`. Bisected down to `python3Packages.async-timeout: 3.0.1 -> 4.0.1`:

```
$ nix build -f. python3Packages.ircrobots -L
...
python3.9-ircrobots> Requirement already satisfied: anyio in /nix/store/yw51l7qgnzd8zsipqsxmfywc5j366a0a-python3.9-anyio-3.3.4/lib/python3.9/site-packages (from ircrobots==0.3.8) (3.3.4)
python3.9-ircrobots> ERROR: Could not find a version that satisfies the requirement async-timeout~=3.0.1 (from ircrobots) (from versions: none)
python3.9-ircrobots> ERROR: No matching distribution found for async-timeout~=3.0.1
```
