From: "reckenrode" <reckenrode@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] gnugrep: enable parallel build and tests
Date: Wed, 07 Jun 2023 12:06:16 +0000
Message-ID: <236229.c1580673489@nixpkgs.nixlore.dev>
In-Reply-To: <236229@nixpkgs.nixlore.dev>
References: <236229@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/236229#issuecomment-1580673489
X-GitHub-Login: reckenrode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Looks like an emulator deficiency. Is it generally able to run testsuites of most other programs?

Normally, yes.

This particular test creates a pathological file with a million left-parens then tries to grep it. The test wants grep to crash, but it doesn’t crash with the expected error message (`grep: stack overflow`), so the test fails.

If you perform the test manually (create the file, try to grep it), it does crash in the expected way. There’s something about the test environment it sets up that causes the Rosetta 2 error.
