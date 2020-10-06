From: "dmivankov" <dmivankov@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: bazel: update to 3.5.0
Date: Tue, 06 Oct 2020 09:35:28 +0000
Message-ID: <97497.c704151532@nixpkgs.nixlore.dev>
In-Reply-To: <97497@nixpkgs.nixlore.dev>
References: <97497@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/97497#issuecomment-704151532
X-GitHub-Login: dmivankov
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Using bazel itself (so, older but recent enough version or one from a binary distribution)
```sh
bazel query 'kind(http_archive, //external:all) + kind(http_file, //external:all) + kind(distdir_tar, //external:all) + kind(git_repository, //external:all)' --output build
```
will produce the list of dependencies without fancy language features

Notes:
- not sure whether we need to handle git_repository's
- there's also xml output option, but build format looks easier to handle
- bazel query will download multiple GBs the first time, including j2obc, jdk and other things
