From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/systemd.tmpfiles: add structured attrs
Date: Tue, 24 Nov 2020 18:00:01 +0000
Message-ID: <97702.c733143092@nixpkgs.nixlore.dev>
In-Reply-To: <97702@nixpkgs.nixlore.dev>
References: <97702@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/97702#issuecomment-733143092
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

You can just drop the `d` line from your own config, which is the duplicate  that `systemd-tmpfiles` complains about.

The `a` ones are additive, and should be applied after the `d`, even though `tmpfilles.d(5)` isn't super clear about this, only about them happening in the same fixed order:

```
       If multiple files specify the same path, the entry in the file with the
       lexicographically earliest name will be applied (note that lines suppressed due to the "!"  are filtered before application, meaning that if an early line carries the exclamation mark and is suppressed because of
       that, a later line matching in path will be applied). All other conflicting entries will be logged as errors. When two lines are prefix path and suffix path of each other, then the prefix line is always created
       first, the suffix later (and if removal applies to the line, the order is reversed: the suffix is removed first, the prefix later). Lines that take globs are applied after those accepting no globs. If multiple
       operations shall be applied on the same file (such as ACL, xattr, file attribute adjustments), these are always done in the same fixed order. Except for those cases, the files/directories are processed in the order
       they are listed.
```
