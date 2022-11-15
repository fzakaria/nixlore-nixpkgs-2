From: "7c6f434c" <7c6f434c@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/security/wrappers: simplifications and a fix for #98863
Date: Tue, 15 Nov 2022 10:19:47 +0000
Message-ID: <199599.c1315097152@nixpkgs.nixlore.dev>
In-Reply-To: <199599@nixpkgs.nixlore.dev>
References: <199599@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/199599#issuecomment-1315097152
X-GitHub-Login: 7c6f434c
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think we have quite a few optional setuid wrappers even in NixOS options, so needing to fetch GCC for them is still a regression. Of course, for my system I need GCC anyway…

`/proc/self/exe` could be used by _concatenating_ the path to the executable, not replacing inside, but this assumes things about `/proc` (although if `/proc` is not mounted on NixOS, things are probably broken anyway?)

sed-replacing a string after checking it is indeed present and unique might be safe until linkers start implementing something very unexpected.
