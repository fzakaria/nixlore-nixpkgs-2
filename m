From: "danieldk" <danieldk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixpkgs-docs: when to prefer passthru.tests over installCheckPhase
Date: Sun, 18 Apr 2021 12:47:47 +0000
Message-ID: <119731.rc615394797@nixpkgs.nixlore.dev>
In-Reply-To: <119731.rc615367755@nixpkgs.nixlore.dev>
References: <119731@nixpkgs.nixlore.dev> <119731.rc615367755@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/119731#discussion_r615394797
X-GitHub-Login: danieldk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/stdenv/meta.chapter.md b/doc/stdenv/meta.chapter.md
> @@ -134,7 +134,29 @@ Attribute Set `lib.platforms` defines [various common lists](https://github.com/
> [...]
> +      version-check = runCommand "key-help" {} ''
> +        ${key}/bin/KeY --help | grep -Fw ${version}
> +        touch $out
> +      '';
> +    }
> +  }
> +};
> +in key

I agree that not running tests for overrides is unexpected. But `let self = ...; in self` always felt like accidental complexity that makes derivations much harder to read unless you have in-dept Nix knowledge.

I am wondering if there isn't a more elegant solution. E.g. allowing tests to be `self`-taking functions and having `mkDerivation` pass `self`?
