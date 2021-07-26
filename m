From: "nh2" <nh2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/33] [staging] python3: 3.8 -> 3.9
Date: Mon, 26 Jul 2021 13:24:19 +0000
Message-ID: <128634.c886700968@nixpkgs.nixlore.dev>
In-Reply-To: <128634@nixpkgs.nixlore.dev>
References: <128634@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/128634#issuecomment-886700968
X-GitHub-Login: nh2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@jonringer I just read https://github.com/NixOS/nixpkgs/commit/1e47dd9cb847f57ec859c071d6c697270a53d1e7 and wonder if the numbers really support turning LTO.

Filtering only to the `Significant rows`, there appears to be more slowdown than speedup:

```
faster 1.03x | 2to3
faster 1.03x | richards
faster 1.06x | mako
faster 1.06x | python_startup_no_site
faster 1.08x | python_startup

slower 1.02x | logging_silent
slower 1.03x | pickle_pure_python
slower 1.04x | scimark_monte_carlo
slower 1.05x | pickle
slower 1.05x | scimark_lu
slower 1.08x | float
slower 1.09x | regex_effbot
slower 1.18x | regex_dna
```
