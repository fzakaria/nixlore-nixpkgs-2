From: "happysalada" <happysalada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] stdenv: define used hook variables
Date: Fri, 10 Dec 2021 23:25:38 +0000
Message-ID: <150080.c991370335@nixpkgs.nixlore.dev>
In-Reply-To: <150080@nixpkgs.nixlore.dev>
References: <150080@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/150080#issuecomment-991370335
X-GitHub-Login: happysalada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@andersk thank you for commenting and sorry about the missing references, I'll make sure to include those next time.

Here is my understanding.
when runHook gets called with the string "preHook" for example
hooksSlice="preHooks[@]"
then `${!preHooks}` is actually `${preHooks[@]}`.
I thought about defining the `preHooks` array since we have `set -u` to
- clarify what variables are actually being used in stdenv (IMO that is one of the benefit of `set -u`, force all used variables to be defined so that people can actually be aware of them)
- doing variable expansion with an undefined variable under `set -u` was problematic with another shell.
- I also wanted to simplify the syntax. That however doesn't work, bash complains about an unbound variable when using ${!hooksSlice} only (even though the variable is defined. I believe that is what the comment is referring to.).

Thank you for your knowledge on this!
