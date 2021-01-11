From: "Profpatsch" <Profpatsch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] treewide: with stdenv.lib; in meta -> with lib;
Date: Mon, 11 Jan 2021 09:38:09 +0000
Message-ID: <108978.c757806588@nixpkgs.nixlore.dev>
In-Reply-To: <108978@nixpkgs.nixlore.dev>
References: <108978@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/108978#issuecomment-757806588
X-GitHub-Login: Profpatsch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Okay, ran the eval and made sure the check from above

```
    git diff nixpkgs/master...FETCH_HEAD --word-diff=porcelain --word-diff-regex="[a-zA-Z_][a-zA-Z0-9_'-]*" |
        grep -e '^[+-]' |
        grep -ve '^\(+++\|---\)' |
        sort -u
```

proudces

```
+lib
-stdenv
```
