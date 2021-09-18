From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] stdenv: re-add isMachO helper function
Date: Sat, 18 Sep 2021 02:35:05 +0000
Message-ID: <138334.r757939422@nixpkgs.nixlore.dev>
In-Reply-To: <138334@nixpkgs.nixlore.dev>
References: <138334@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/138334#pullrequestreview-757939422
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

I did a quick test and it works, although only for LC_ALL=C, although that's not a fault of this PR.

Perhaps a better approach would be to convert it to do `[ "$(od -An -N4 -t x1 /bin/sh)" = " cf fa ed fe" ] && echo true || echo false`.

Reviewed-by: veprbl <veprbl@users.noreply.github.com>
