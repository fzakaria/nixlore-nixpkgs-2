From: "IvarWithoutBones" <IvarWithoutBones@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] doc/testers: testVersion -> testers.testVersion, add example
Date: Thu, 15 Sep 2022 20:47:00 +0000
Message-ID: <190818.rc972406704@nixpkgs.nixlore.dev>
In-Reply-To: <190818.rc968245612@nixpkgs.nixlore.dev>
References: <190818@nixpkgs.nixlore.dev> <190818.rc968245612@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/190818#discussion_r972406704
X-GitHub-Login: IvarWithoutBones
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

> The grep -Fw means, it searches for a word, with whitespace in front and end. It fails when it has "v1.0", so we have to add the "v" here. The whole output line does not have to match.

Ah, I wasn't aware of that. Thanks for letting me know :+1: 

I've added your comment with some slight alterations.
