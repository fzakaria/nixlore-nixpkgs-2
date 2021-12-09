From: "aszlig" <aszlig@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/25] rewrite autoPatchelfHook in python
Date: Thu, 09 Dec 2021 01:18:46 +0000
Message-ID: <149731.r827058362@nixpkgs.nixlore.dev>
In-Reply-To: <149731@nixpkgs.nixlore.dev>
References: <149731@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/149731#pullrequestreview-827058362
X-GitHub-Login: aszlig
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks a lot for the effort! This btw. would probably also make it less ugly to use it standalone, extend it or even move it out of tree one day.

I added a few comments here and there, some of them are rather nit-picky and opinionated so feel free to ignore them.

Speaking of nit-picky: I'd also generally prefer to be in line with [PEP-8](https://www.python.org/dev/peps/pep-0008/), eg. using snake case instead of camelCase names for functions and variables. The reason is that it's more consistent with other Python code in nixpkgs and also matches that of most Python FOSS libraries out there.

Most of the comments also assume the use of `pathlib.Path` and I also usually tend use type annotations.

Anyway, as mentioned, these are just personal opinions.

If it comes to functionality: Have you actually tested this against software using `autoPatchelfHook` and checked whether it produces different results? Especially when it comes to `androidenv`, since the latter uses some of the provided shell functions we had so far.
