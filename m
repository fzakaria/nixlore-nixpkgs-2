From: "vobloeb" <vobloeb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: $SOURCE_DATE_EPOCH is always 1 if `src=` points to a local directory
Date: Tue, 09 Feb 2021 22:51:27 +0000
Message-ID: <112595@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/112595
X-GitHub-Login: vobloeb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I do not think it is a bug to fix. Better something to brainstorm.

When there is a derivation whose `src` points to a tarball (or `fetchurl` a tarball), the source files have timestamps.
But when there is something like `src = ./dev/directory`, the directory gets copied to Nix Store first, and on this step all timestamps are set to `1970-01-01T00:00:01Z`

It might looks a minor inconvenience, but it has some bad consequences.
For example `$SOURCE_DATE_EPOCH` is not set to the timestamp of the newest source file and remains the same ("1") while source is getting changed. That results in various caching issues (always `Last-Modified: Thu, 01 Jan 1970 00:00:01 GMT` on embedded web-servers, etc) when `src=/dev/directory`, but the issues disappear with `src=fetchurl{url="....../sources.tar.gz";}`

It would be nice to find a way to skip copying src directory to the Nix Store.
Or, at least, copy it there in a form which preserves timestamps (tarball?).

---
GitHub: https://github.com/NixOS/nixpkgs/issues/112595
