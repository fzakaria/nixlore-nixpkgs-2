From: "raboof" <raboof@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python2 and python3: build unoptimized bytecode again
Date: Wed, 28 Apr 2021 06:54:55 +0000
Message-ID: <120858.c828196713@nixpkgs.nixlore.dev>
In-Reply-To: <120858@nixpkgs.nixlore.dev>
References: <120858@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/120858#issuecomment-828196713
X-GitHub-Login: raboof
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Not having the default bytecode resulted in a significant performance hit.

If I understood #118810 correctly the change in #107965 caused downstream projects to recompile the python stdlib basically every time it's used, since it wouldn't use the optimized ones without flags and couldn't save the compiled ones.

That indeed sounds like an obvious significant performance hit (even without seeing numbers), so as much as I'd like to have python reproducible, it sounds reasonable to merge this and keep looking for another solution.

How do other distributions solve this? Perhaps they don't ship the compiled artifacts, but are more lenient in allowing writing them somewhere when they're first compiled? Or don't they have reproducible python packages either? https://ismypackagereproducibleyet.org/?pkg=python&query=query suggests OpenSUSE has a reproducible python package, but I haven't investigated what's in there yet.
