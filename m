From: "holymonson" <holymonson@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [WIP] darwin/apple-sdk: add parse-sdk
Date: Fri, 05 Feb 2021 14:48:16 +0000
Message-ID: <111658.c774077397@nixpkgs.nixlore.dev>
In-Reply-To: <111658@nixpkgs.nixlore.dev>
References: <111658@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/111658#issuecomment-774077397
X-GitHub-Login: holymonson
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Don't know if this is helpful here, but i had (yet another) go at integrating stubs with a rewriting helper (https://github.com/thefloweringash/rewrite-tbd) in [thefloweringash@a42a53c](https://github.com/thefloweringash/nixpkgs/commit/a42a53ce57ed7aaa4101f1284412511f57fe4a2a).

@thefloweringash your `rewrite-tbd` seems trying to analyze and fix reexports during installPhase. I was thinking maybe we could parse sdk in advance, extracting the information on which .tbd to fix and what path to be replaced, then a simple `substituteInPlace` may do the job. But I don't know if this could work on 11.0 because I'm still running on 10.15, and I only find 2 reexports in 10.12 sdk.
