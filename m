From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] [21.11] zlib: 1.2.11 -> 1.2.12
Date: Sat, 02 Apr 2022 11:13:03 +0000
Message-ID: <166610.c1086617697@nixpkgs.nixlore.dev>
In-Reply-To: <166610@nixpkgs.nixlore.dev>
References: <166610@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/166610#issuecomment-1086617697
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I can't confirm it yet (I am without access with a Linux machine at the moment), however this will probably break all packages depending on GraalVM and using the `zip` module in Java. This is a known bug: https://github.com/oracle/graal/issues/4439 (yeah, it is closed because the original bug report is for the removal of 1.2.11 version from zlib website, but the issue itself is not fixed and I am trying to raise this).

Given this issue and the one with Perl linked above, wouldn't it better that we just backport the security patches (#165951) instead for `release-21.11` instead? I fear that this may break more things than expected.

Of course, on `master` we should continue with the 1.2.12 bump instead.
