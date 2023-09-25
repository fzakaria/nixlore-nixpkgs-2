From: "aehlig" <aehlig@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] justbuild: init at 1.2.1
Date: Mon, 25 Sep 2023 21:20:39 +0000
Message-ID: <256884.c1734479158@nixpkgs.nixlore.dev>
In-Reply-To: <256884@nixpkgs.nixlore.dev>
References: <256884@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/256884#issuecomment-1734479158
X-GitHub-Login: aehlig
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Now the hash mismatch only occurred on darwin [...]

The fact that it only fails at Darwin suspiciously sounds like case-insensitive (but case preserving) file systems. Could it have to do with the fact that we have both,
- a file `test/end-to-end/TARGETS`, as well as
- a directory `test/end-to-end/targets`.

As those are only tests, they're not used in that derivation anyway. So if there is an easy way to tell to ignore the directory `test` in the description of the sources, that could be an easy downstream fix; if you can confirm that this is the problem, we will rename the directory upstream and do a point release, if needed.
