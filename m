From: "mightyiam" <mightyiam@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: PipeWire status tracking issue
Date: Tue, 21 Sep 2021 15:04:15 +0000
Message-ID: <102547.c924077520@nixpkgs.nixlore.dev>
In-Reply-To: <102547@nixpkgs.nixlore.dev>
References: <102547@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/102547#issuecomment-924077520
X-GitHub-Login: mightyiam
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

A git bisect of nixpkgs looking for the first commit that results a failing `pw-play`:

```
There are only 'skip'ped commits left to test.
The first bad commit could be any of:
dab7fef97b0308d413142a5feb6f4e934714a294
549666bd96189f7aefafcf1b413eea05c42ab0a4
We cannot bisect more!
```

These are:
dab7fef97b0308d413142a5feb6f4e934714a294
549666bd96189f7aefafcf1b413eea05c42ab0a4

Which seem to be in the same pull request.

I skipped one of these because it failed to build:

```
spa/meson.build:31:4: ERROR: Dependency "libfreeaptx" not found, tried pkgconfig
```
---

I wouldn't know what to check. Here is the pw-dump:
https://gist.github.com/mightyiam/b7e4cdfd3bfd9b60e8cdd28a30629230
