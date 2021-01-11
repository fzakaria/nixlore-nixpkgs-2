From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] treewide: with stdenv.lib; in meta -> with lib;
Date: Mon, 11 Jan 2021 06:31:13 +0000
Message-ID: <108978.c757652580@nixpkgs.nixlore.dev>
In-Reply-To: <108978@nixpkgs.nixlore.dev>
References: <108978@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/108978#issuecomment-757652580
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Profpatsch I've found a bug:

> -       stdenv.isCygwin # XXX: `test-dup2' segfaults on Cygwin 6.1
> +       stdenvisCygwin # XXX: `test-dup2' segfaults on Cygwin 6.1

My strategy for reviewing this sort of change is focused on identifying bad
changes rather than ensuring exhaustiveness.  To that end, I ran the
following:

    git fetch nixpkgs # your remote may be called "origin"
    git fetch nixpkgs pull/108978/head
    git diff nixpkgs/master...FETCH_HEAD --word-diff=porcelain --word-diff-regex="[a-zA-Z_][a-zA-Z0-9_'-]*" |
        grep -e '^[+-]' |
        grep -ve '^\(+++\|---\)' |
        sort -u

(Thanks @puckipedia for the Nix identifier regex.)

Which will show me every unique word addition and deletion.  This PR
will only be correct when the output of that pipeline is:

    +lib
    -stdenv

(The +lib comes from having to add lib as an argument)

Currently it outputs:

    +lib
    -stdenv
    +stdenvisCygwin
    -stdenv.isCygwin
    +stdenvisFreeBSD
    -stdenv.isFreeBSD
    +stdenvisSunOS
    -stdenv.isSunOS

And thus the problem is identified.

This check is not exhaustive for correctness, but passing this check
is a necessary part of correctness.
