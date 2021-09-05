From: "andersk" <andersk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] stdenv: fix build times
Date: Sun, 05 Sep 2021 02:00:50 +0000
Message-ID: <136696.c913071064@nixpkgs.nixlore.dev>
In-Reply-To: <136696@nixpkgs.nixlore.dev>
References: <136696@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/136696#issuecomment-913071064
X-GitHub-Login: andersk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I’m guessing we don’t actually need the `$NIX_BUILD_TOP/.times` file. `$NIX_BUILD_TOP` is a temporary directory; the `.times` file looks like it’s just a side effect of how the existing code was written, and there are no other references to it.

Not sure if anything cares about the format of the `build time elapsed:` line.
