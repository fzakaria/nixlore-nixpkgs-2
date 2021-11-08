From: "risicle" <risicle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libkml: bump to unreleased version for test suite fix
Date: Mon, 08 Nov 2021 20:29:25 +0000
Message-ID: <145071.c963546746@nixpkgs.nixlore.dev>
In-Reply-To: <145071@nixpkgs.nixlore.dev>
References: <145071@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/145071#issuecomment-963546746
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Sorry, those damned resolved comments.

Fails on macos 10.15 though:

```
[  5%] Linking CXX shared library ../../../lib/libkmlbase.dylib
Undefined symbols for architecture x86_64:
  "_crc32", referenced from:
      _libkml_unzReadCurrentFile in unzip.c.o
  "_get_crc_table", referenced from:
      _libkml_unzOpenCurrentFile3 in unzip.c.o
  "_inflate", referenced from:
      _libkml_unzReadCurrentFile in unzip.c.o
  "_inflateEnd", referenced from:
      _libkml_unzClose in unzip.c.o
      _libkml_unzCloseCurrentFile in unzip.c.o
      _libkml_unzOpenCurrentFile3 in unzip.c.o
      _libkml_unzDetach in unzip.c.o
  "_inflateInit2_", referenced from:
      _libkml_unzOpenCurrentFile3 in unzip.c.o
ld: symbol(s) not found for architecture x86_64
```
