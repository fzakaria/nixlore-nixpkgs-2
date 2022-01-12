From: "anund" <anund@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: steamrt copy of libcurl-gnutls.so.4 segfaults when used in steam fhs-env
Date: Wed, 12 Jan 2022 09:43:39 +0000
Message-ID: <154479.c1010844624@nixpkgs.nixlore.dev>
In-Reply-To: <154479@nixpkgs.nixlore.dev>
References: <154479@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/154479#issuecomment-1010844624
X-GitHub-Login: anund
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Using `ldd` it's clear I overlooked where exactly the copy of `libcurl-gnutls.so.4` comes from. The broken version comes from the steamrt package and not nixpkgs. The work around to include the `.out` results in a copy from nixpkgs being placed in `/lib64/` in the fhs-env (a directory searched earlier in the loading process). That fixes the issue and rules out any binary issues for any of the other usages of this `curl.override...` pattern.

This is a steam only issue.
```
>appimage-run bash 
>ldd TheEternalCastle
...
libcurl-gnutls.so.4 => not found
...
```
