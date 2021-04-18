From: "Ekleog" <Ekleog@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixpkgs-docs: when to prefer passthru.tests over installCheckPhase
Date: Sun, 18 Apr 2021 11:20:25 +0000
Message-ID: <119731.rc615383934@nixpkgs.nixlore.dev>
In-Reply-To: <119731.patch.d09e0be1c487@nixpkgs.nixlore.dev>
References: <119731@nixpkgs.nixlore.dev> <119731.patch.d09e0be1c487@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/119731#discussion_r615383934
X-GitHub-Login: Ekleog
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/stdenv/meta.chapter.md b/doc/stdenv/meta.chapter.md
> @@ -134,7 +134,29 @@ Attribute Set `lib.platforms` defines [various common lists](https://github.com/
>  This attribute is special in that it is not actually under the `meta` attribute set but rather under the `passthru` attribute set. This is due to how `meta` attributes work, and the fact that they are supposed to contain only metadata, not derivations.
>  :::
>  
> -An attribute set with as values tests. A test is a derivation, which builds successfully when the test passes, and fails to build otherwise. A derivation that is a test needs to have `meta.timeout` defined.
> +An attribute set with tests as values. A test is a derivation, which builds successfully when the test passes, and fails to build otherwise. A derivation that is a test needs to have `meta.timeout` defined.

```suggestion
An attribute set with tests as values. A test is a derivation, which builds successfully when the test passes, and fails to build otherwise.
```

I think I probably had added the note about `meta.timeout` when initially introducing `passthru.tests`… but it looks like the usage settled on not actually setting it, because it's cumbersome, and it totally makes sense. So maybe let's take advantage of the fixes in this line to remove this sentence, which incidentally doesn't actually match what's done in the paragraph below? :)
