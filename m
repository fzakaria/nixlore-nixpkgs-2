From: "davidak" <davidak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] doc/testers: testVersion -> testers.testVersion, add example
Date: Mon, 12 Sep 2022 10:34:54 +0000
Message-ID: <190818.rc968252413@nixpkgs.nixlore.dev>
In-Reply-To: <190818.rc968245612@nixpkgs.nixlore.dev>
References: <190818@nixpkgs.nixlore.dev> <190818.rc968245612@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/190818#discussion_r968252413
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

https://github.com/NixOS/nixpkgs/blob/a23fbeb6e8d5c7f35c9feba25da0061ebcf79efe/pkgs/build-support/testers/default.nix#L12

The `grep -Fw` means, it searches for a word, with whitespace in front and end. It fails when it has "v1.0", so we have to add the "v" here. The whole output line does not have to match.

Feel free to suggest better comment text. My suggestion is a bit confusing.
