From: "abathur" <abathur@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixpkgs-docs: when to prefer passthru.tests over installCheckPhase
Date: Tue, 20 Apr 2021 18:28:03 +0000
Message-ID: <119731.rc616938507@nixpkgs.nixlore.dev>
In-Reply-To: <119731.patch.d09e0be1c487@nixpkgs.nixlore.dev>
References: <119731@nixpkgs.nixlore.dev> <119731.patch.d09e0be1c487@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/119731#discussion_r616938507
X-GitHub-Login: abathur
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/stdenv/meta.chapter.md b/doc/stdenv/meta.chapter.md
> @@ -134,7 +134,27 @@ Attribute Set `lib.platforms` defines [various common lists](https://github.com/
> [...]
> +    version-check = runCommand "key-help" {} ''
> +      ${key}/bin/KeY --help | grep -Fw ${version}
> +      touch $out
> +    '';
> +  };
> +}
> +```
> +

I [mentioned this out in the main thread](https://github.com/NixOS/nixpkgs/pull/119731#issuecomment-822089022), but I guess I'll attach it here since you pinged me :)

> Without a resource covering what to test, I imagine some readers will see the help/version example here as a straightforward example of a test that is good/desirable or at least acceptable. It might be good to drop some breadcrumbs about where it sits on the various scales (Is it just a trivial example that was once acceptable but would get laughed out of PR review these days? Is it the minimum-meaningful test, or all we should aspire until everything is at this level?)
> 
> If it is trivial, saying so is probably enough. If it is meaningful, a quick high-level note on ~why it's meaningful might be a good stop-gap for orienting people towards appropriate values?

I think it would be good to have a little context on this before or after the example, but I don't see it as a blocker and realize you might not know the answer.
