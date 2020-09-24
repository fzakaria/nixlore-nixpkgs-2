From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sbcl: 2.0.2 -> 2.0.7, eliminate risky alias scheme
Date: Thu, 24 Sep 2020 19:49:08 +0000
Message-ID: <94913.c698553106@nixpkgs.nixlore.dev>
In-Reply-To: <94913@nixpkgs.nixlore.dev>
References: <94913@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/94913#issuecomment-698553106
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm all up to discarding old aliases (https://github.com/NixOS/nixpkgs/pull/89264 & https://github.com/NixOS/nixpkgs/pull/88714). But, I think in this case you don't have a choice but keep some kind of alias, to keep packages from failing to build. Quoting @7c6f434c 's commit message:

```
sbcl: reinstate 2.0.0; add sbcl_2_0_1 for 2.0.1

2.0.1 is too fresh for current Quicklisp (for example, CFFI fails)
```

https://github.com/NixOS/nixpkgs/commit/1f0b4b19aac825be685ea637139e5607d9089cf7

I can imagine how you don't like that alias, and I [feel you](https://discourse.nixos.org/t/nixpkgs-policy-regarding-libraries-available-in-multiple-versions/7026/3). What I'd do is update the `sbcl_2_0_2` alias, and make all packages that need the old version use it explicitly - make the packages that need the old sbcl "the exception". Just like in https://github.com/NixOS/nixpkgs/pull/89731/commits. You probably don't have a choice, but test the build of every package using sbcl directly.

As a bonus, I would also discard the almost copy pasted 2.0.0.nix file in favor of an override to the latest version.
