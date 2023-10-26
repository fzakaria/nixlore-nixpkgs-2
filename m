From: "lovesegfault" <lovesegfault@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `bootstrapFiles` should be updated periodically to avoid arcane bugs in stale binaries
Date: Thu, 26 Oct 2023 20:49:10 +0000
Message-ID: <253713.c1781875120@nixpkgs.nixlore.dev>
In-Reply-To: <253713@nixpkgs.nixlore.dev>
References: <253713@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/253713#issuecomment-1781875120
X-GitHub-Login: lovesegfault
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

A follow-on thought, one thing that deserves consideration is the structure of the files in s3, it's kind of nonsensical right now.

If the plan for the future is "we always update all the tarballs periodically", perhaps it should be:
```
bootstrap/<nixpkgs-commit>/<arch>/<contents>
```
So, for example, we'd have:
```
bootstrap/05ef940b94fe76e7ac06ea45a625adc8e4be96f9/x86_64-apple-darwin/<stuff>
bootstrap/05ef940b94fe76e7ac06ea45a625adc8e4be96f9/aarch64-apple-darwin/<stuff>
bootstrap/05ef940b94fe76e7ac06ea45a625adc8e4be96f9/x86_64-unknown-linux-gnu/<stuff>
...
```
(cc. @Ericson2314, @amjoseph-nixpkgs b/c of platform naming)
