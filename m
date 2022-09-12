From: "davidak" <davidak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] doc/testers: testVersion -> testers.testVersion, add example
Date: Mon, 12 Sep 2022 10:27:08 +0000
Message-ID: <190818.rc968245612@nixpkgs.nixlore.dev>
In-Reply-To: <190818.patch.6c40872147f3@nixpkgs.nixlore.dev>
References: <190818@nixpkgs.nixlore.dev> <190818.patch.6c40872147f3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/190818#discussion_r968245612
X-GitHub-Login: davidak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/builders/testers.chapter.md b/doc/builders/testers.chapter.md
> @@ -14,19 +14,25 @@ for example when using an 'old' hash in a fixed-output derivation.
> [...]
>    command = "KeY --help";
>    # Wrong '2.5' version in the code. Drop on next version.
>    version = "2.5";
>  };
> +
> +passthru.tests.version = testers.testVersion {
> +  package = ghr;
> +  # The output needs to match 'version' exactly.

```suggestion
  # The output needs to contain the 'version' string exactly without prefix.
```
