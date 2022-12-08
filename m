From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] doc: auto-generate asserts and attrset library docs
Date: Thu, 08 Dec 2022 19:20:01 +0000
Message-ID: <126213.rc1043734717@nixpkgs.nixlore.dev>
In-Reply-To: <126213.patch.ac1ae0a58e4f@nixpkgs.nixlore.dev>
References: <126213@nixpkgs.nixlore.dev> <126213.patch.ac1ae0a58e4f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/126213#discussion_r1043734717
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/asserts.nix b/lib/asserts.nix
> @@ -16,11 +16,15 @@ rec {
>         assertMsg :: Bool -> String -> Bool
>    */
>    # TODO(Profpatsch): add tests that check stderr
> -  assertMsg = pred: msg:
> +  assertMsg =
> +    # Condition under which the `msg` should not be printed
> +    pred:

```suggestion
    # Predicate that needs to succeed, otherwise `msg` is thrown
    pred:
```
