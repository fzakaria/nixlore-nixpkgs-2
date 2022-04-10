From: "tpwrules" <tpwrules@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cpython: have powerpc64le use "ppc64le" to follow PEP600
Date: Sun, 10 Apr 2022 14:23:46 +0000
Message-ID: <168083.c1094285829@nixpkgs.nixlore.dev>
In-Reply-To: <168083@nixpkgs.nixlore.dev>
References: <168083@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/168083#issuecomment-1094285829
X-GitHub-Login: tpwrules
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I really think this is the better fix now. It seems weird that the distro gets to pick what `sysconfig.get_platform()` reports. We already know because this issue exists that at least pip keys off it to validate wheel names, and theoretically there could be some other software that parses it to load ppc64-specific stuff. If this PR is merged, then both `sysconfig.get_platform()` and `EXT_SUFFIX` should match their values for all other distros that we know of on ppc64le.

I suppose now we can wait for the Nixpkgs Python maintainers to weigh in and see which approach they think is better. But I believe this fixes a genuine bug in Nixpkgs as opposed to simply working around the problem like #168115.
