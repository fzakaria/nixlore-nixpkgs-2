From: "nicoonoclaste" <nicoonoclaste@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] lib.extendMkDerivation: init
Date: Thu, 04 Jan 2024 17:38:27 +0000
Message-ID: <234651.rc1442072970@nixpkgs.nixlore.dev>
In-Reply-To: <234651.rc1440558072@nixpkgs.nixlore.dev>
References: <234651@nixpkgs.nixlore.dev> <234651.rc1440558072@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/234651#discussion_r1442072970
X-GitHub-Login: nicoonoclaste
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/build-helpers/fixed-point-arguments.chapter.md b/doc/build-helpers/fixed-point-arguments.chapter.md
> @@ -0,0 +1,89 @@
> +# Fixed-point arguments of build helpers {#chap-build-helpers-finalAttrs}
> +
> +As mentioned in the beginning of this part, `stdenv.mkDerivation` could alternatively accept a fixed-point function. The input of such function, typically named `finalAttrs`, is expected to be the final state of the attribute set.
> +A build helper like this is said to accept **fixed-point arguments**.

> IIRC, we intentionally avoid the wording "recursive attribute set", as it refers to the anti-pattern we try to replace (rec { ... }).

Odd, the comments in `fixed-point.nix` use that term the other way around, to mean functions whose fix point is the desired attrset, and I don't find it used anywhere else:
```
❯ rg 'recursive attr' lib doc/ nixos/doc
lib/fixed-points.nix
78:    A variant of `fix` that records the original recursive attribute set in the
106:    Modify the contents of an explicitly recursive attribute set in a way that
168:    Create an overridable, recursive attribute set. For example:
