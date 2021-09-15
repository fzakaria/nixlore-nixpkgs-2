From: "YorikSar" <YorikSar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: python3Packages.beautifulsoup4 fails to build on Darwin
Date: Wed, 15 Sep 2021 20:58:05 +0000
Message-ID: <137678.c920370656@nixpkgs.nixlore.dev>
In-Reply-To: <137678@nixpkgs.nixlore.dev>
References: <137678@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/137678#issuecomment-920370656
X-GitHub-Login: YorikSar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've bisected it to the commit
```
commit 03f2cae1bb2741ee54b7d1bd85d26e03dd45ed01 (HEAD, refs/bisect/bad)
Merge: 5fae387b594 231dd103c7a
Author: Sandro <sandro.jaeckel@gmail.com>
Date:   Sun Sep 12 21:34:28 2021 +0200

    Merge pull request #137273 from fabaff/bump-beautifulsoup4
    
    python3Packages.beautifulsoup4: 4.9.3 -> 4.10.0
```
that merged #137273.

It seems `beautifulsoup4` just didn't depend on `lxml` before that update. The issue with `lxml` and `windows-1252` encoding can be reproduced before that commit as well. It also seems like removing `lxml` from `propagatedBuildInputs` fixes the issue.
