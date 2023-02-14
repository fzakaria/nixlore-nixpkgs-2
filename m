From: "lunik1" <lunik1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: LuaTeX only finds fonts in the last directory of OSFONTDIR
Date: Tue, 14 Feb 2023 02:40:05 +0000
Message-ID: <215857.c1429025768@nixpkgs.nixlore.dev>
In-Reply-To: <215857@nixpkgs.nixlore.dev>
References: <215857@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/215857#issuecomment-1429025768
X-GitHub-Login: lunik1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> [1] As a sidenote, kpathsea has the amazing feature to only recurse into symlinked directories when they also have "real" sibling directories. The rationale was that in the 80s this could measurably improve performance since checking for real subdirectories is cheaper (one checks whether `st_nlink` in `stat(2)` is larger than 2.). Surely this does not cause any problems in nixpkgs, right?

Huh, I think this might be behind another issue I was having where font families installed via texlive weren't working. Fortunately the paths were the (o|t)tf files are located is pretty predictable, so you can add them to `OSFONTDIR` and not have to rely on recursive search.
