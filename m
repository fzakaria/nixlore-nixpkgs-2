From: "pacien" <pacien@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] mercurial: 6.2.1 -> 6.2.2
Date: Sun, 04 Sep 2022 13:44:24 +0000
Message-ID: <189379.c1236345368@nixpkgs.nixlore.dev>
In-Reply-To: <189379@nixpkgs.nixlore.dev>
References: <189379@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/189379#issuecomment-1236345368
X-GitHub-Login: pacien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Quoting Sandro (2022-09-04 15:32:38)
> Can you take a look at the failing tests?

Failing tests:

- test-http-bad-server.t:
  - failing because of a formatting discrepancy between python versions
  - Upstream issue: https://bz.mercurial-scm.org/show_bug.cgi?id=6643

- test-hghave.t:
  - failing because of Python 3.12 deprecation messages
  - Upstream issue: https://bz.mercurial-scm.org/show_bug.cgi?id=6729

- test-patchbomb-tls.t:
  - failing because of Python 3.12 deprecation messages
  - Upstream issue: https://bz.mercurial-scm.org/show_bug.cgi?id=6727

Those concern only the tests (which are based on the console outputs).
They are not problematic otherwise.

We could temporarily disable those tests though.
