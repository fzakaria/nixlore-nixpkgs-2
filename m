From: "collares" <collares@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: R package pkgbuild crashes with *** buffer overflow detected ***
Date: Sun, 25 Jul 2021 23:01:50 +0000
Message-ID: <123209.c886270298@nixpkgs.nixlore.dev>
In-Reply-To: <123209@nixpkgs.nixlore.dev>
References: <123209@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/123209#issuecomment-886270298
X-GitHub-Login: collares
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is a combination of two problems, a small buffer and buggy error reporting. Upstream fixed the error reporting and increased the buffer size from 10,000 bytes to 100,000 bytes, see https://bugs.r-project.org/bugzilla/show_bug.cgi?id=18001 for details. This is included in R 4.1.0 (released May 2021), so we just need to update R to get the fix.
