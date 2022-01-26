From: "bobrik" <bobrik@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nix: 2.5.1 -> 2.6.0
Date: Wed, 26 Jan 2022 19:57:27 +0000
Message-ID: <156648.c1022551524@nixpkgs.nixlore.dev>
In-Reply-To: <156648@nixpkgs.nixlore.dev>
References: <156648@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/156648#issuecomment-1022551524
X-GitHub-Login: bobrik
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

As I mentioned before (https://github.com/NixOS/nixpkgs/pull/147376#issuecomment-981226882), it would be really good to avoid merging version bumps that do not build at all.

I bisected the bad commit to this:

* https://github.com/NixOS/nix/commit/d62a9390fcdc0f9e4971e5fab2f667567237b252
```
d62a9390fcdc0f9e4971e5fab2f667567237b252 is the first bad commit
commit d62a9390fcdc0f9e4971e5fab2f667567237b252
Author: Eelco Dolstra <edolstra@gmail.com>
Date:   Mon Jan 17 22:20:05 2022 +0100

    Get rid of std::shared_ptr<std::string> and ref<std::string>

    These were needed back in the pre-C++11 era because we didn't have
    move semantics. But now we do.

 src/libfetchers/tarball.cc                  | 10 +++++-----
 src/libstore/binary-cache-store.cc          | 24 +++++++++++------------
 src/libstore/binary-cache-store.hh          |  9 +++++----
 src/libstore/build/local-derivation-goal.cc |  6 +++---
 src/libstore/daemon.cc                      | 14 +++++++-------
 src/libstore/export-import.cc               |  6 +++---
 src/libstore/filetransfer.cc                | 20 +++++++++----------
 src/libstore/filetransfer.hh                |  8 ++++----
 src/libstore/http-binary-cache-store.cc     |  8 ++++----
 src/libstore/legacy-ssh-store.cc            |  2 +-
 src/libstore/local-fs-store.cc              | 16 +++++++--------
 src/libstore/local-fs-store.hh              |  3 ++-
 src/libstore/local-store.cc                 |  4 ++--
 src/libstore/nar-accessor.cc                |  8 ++++----
 src/libstore/nar-accessor.hh                |  2 +-
 src/libstore/remote-fs-accessor.cc          | 30 +++++++++++++++--------------
 src/libstore/remote-fs-accessor.hh          |  3 +--
 src/libstore/remote-store.cc                |  2 +-
 src/libstore/s3-binary-cache-store.cc       |  2 +-
 src/libstore/s3.hh                          |  4 +++-
 src/libstore/store-api.hh                   |  4 ++--
 src/libutil/compression.cc                  |  8 ++++----
 src/libutil/compression.hh                  |  4 ++--
 src/libutil/serialise.cc                    |  6 +++---
 src/libutil/serialise.hh                    | 11 ++++++-----
 src/libutil/tests/compression.cc            | 28 +++++++++++++--------------
 src/libutil/util.cc                         |  4 ++--
 src/nix/add-to-store.cc                     |  6 +++---
 src/nix/cat.cc                              |  2 +-
 src/nix/ls.cc                               |  2 +-
 src/nix/make-content-addressable.cc         |  8 ++++----
 src/nix/profile.cc                          |  6 +++---
 src/nix/upgrade-nix.cc                      |  2 +-
 33 files changed, 138 insertions(+), 134 deletions(-)
```
