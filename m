From: "risicle" <risicle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] curl: enable tests
Date: Fri, 29 Apr 2022 17:46:04 +0000
Message-ID: <170828.c1113568253@nixpkgs.nixlore.dev>
In-Reply-To: <170828@nixpkgs.nixlore.dev>
References: <170828@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/170828#issuecomment-1113568253
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I do agree with you @Mindavi about concerns over these tests causing problems, and in some cases (see qemu) I've initially only enabled tests in a variant included in the `passthru.tests`. The biggest problem I see with this though, is that fails to properly deal with a package's numerous variants because of the self-referential problems `passthru.tests` has - and how we usually address them - i.e. allow `callPackage` to feed in the package from the top-level nixpkgs fixed-point. In this case only the vanilla package ever gets tested (let's not go into the semantics of `myCurlVariant.tests` therefore being misleading).

As for the time spent, I tend to think more about the potential time saved in catching problems early.
