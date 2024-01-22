From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] glibc: 2.38-23 -> 2.38-27
Date: Mon, 22 Jan 2024 14:02:43 +0000
Message-ID: <258972.rc1461907135@nixpkgs.nixlore.dev>
In-Reply-To: <258972.rc1454962456@nixpkgs.nixlore.dev>
References: <258972@nixpkgs.nixlore.dev> <258972.rc1454962456@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/258972#discussion_r1461907135
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/glibc/2.38-master.patch.gz b/pkgs/development/libraries/glibc/2.38-master.patch.gz

We sometimes backport security fixes and tests that validate they work. In some cases the test artifacts are in fact binary (think image formats, asn1, ...), but we'd still like to have them, to ensure the patch works, and does not regress.

This is especially relevant, since [fetchpatch drops binary hunks](https://github.com/NixOS/nixpkgs/issues/204320), and even then we sometimes need to put a rebased patch into the tree.
