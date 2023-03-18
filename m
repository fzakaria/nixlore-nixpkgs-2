From: "oxalica" <oxalica@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] tree-wide: convert rust with git deps to importCargoLock
Date: Sat, 18 Mar 2023 10:39:54 +0000
Message-ID: <221716.c1474808672@nixpkgs.nixlore.dev>
In-Reply-To: <221716@nixpkgs.nixlore.dev>
References: <221716@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/221716#issuecomment-1474808672
X-GitHub-Login: oxalica
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Nixpkgs size increase of this PR is ~5% before compression, ~6% after compression.
```
$ fd '^Cargo.lock$' -X cat | wc -c
8.8Mi

$ git archive --format=tar HEAD~3 | wc -c
162600960
$ git archive --format=tar HEAD | wc -c
170997760

$ git archive --format=tar.gz HEAD~3 | wc -c
34881234
$ git archive --format=tar.gz HEAD | wc -c
37023424
```
