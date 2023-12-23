From: "oliviacrain" <oliviacrain@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: ibus: does not build reproducibly
Date: Sat, 23 Dec 2023 17:43:00 +0000
Message-ID: <230290.c1868339116@nixpkgs.nixlore.dev>
In-Reply-To: <230290@nixpkgs.nixlore.dev>
References: <230290@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/230290#issuecomment-1868339116
X-GitHub-Login: oliviacrain
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Someone from openSUSE [reported this same issue upstream](https://github.com/ibus/ibus/issues/2272), but the maintainer seemed uninterested in pursuing this bug.

openSUSE [invokes `make` without parallelism](https://build.opensuse.org/package/view_file/openSUSE:Factory/ibus/ibus.spec?expand=1&rev=123) (line 272) to achieve a reproducible build. The build is already ~7 minutes long though, we'd be better off in the long run if we helped fix the actual build system bug. I might have time to take a look in the next couple of weeks.
