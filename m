From: "7c6f434c" <7c6f434c@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/19] lispPackagesLite: pure Nix: Common Lisp modules without QuickLisp
Date: Sun, 06 Nov 2022 20:20:37 +0000
Message-ID: <199851.c1304885527@nixpkgs.nixlore.dev>
In-Reply-To: <199851@nixpkgs.nixlore.dev>
References: <199851@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/199851#issuecomment-1304885527
X-GitHub-Login: 7c6f434c
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

>> Nope. As show the scars in _our_ infrastructure, Quicklisp works pretty well even if the deps are mislisted. Well, you need to specify things in ASDF, but this can rely on arbitrary additional methods to ASDF generic functions…
>
>What do you mean about deps being mislisted?

Quicklisp lists dependencies of systems in its own system list file. These are autogenerate from the package content, but also these are just hints.

If the deps end up wrong… nothing noticeable happens, because there are hooks inserted into ASDF to fallback to just download the necessary tarball if it wasn't fetch as a listed dependency. So converting the dep list by looking at Quicklisp usually works, but it can fail while Quicklisp doesn't.

>As for this:
>
>> By just entering more information by hand than needs to be entered by hand into quicklisp project list?
>
>Yes, I think we mean the same thing, yes. To some people, this is a feature, to others it's an anti-feature. 

I mean, for various obvious reasons we already hae some lisp packages defined manually in each version of quicklisp-based tooling…

>Let me emphasize this is just a POC, an exploration. :)

Well, the question is a PoC _of what_… 

> To be abundantly clear: I'm working on this *for me*.

… and given that in any case Quicklisp fetcher generates code for Quicklisp-agnostic lower layer, whether it is useful to use it as a replacement lower layer or not.
