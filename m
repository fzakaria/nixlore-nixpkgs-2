From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] lib: add strings.toIntBase10 to parse zero-padded strings
Date: Sat, 09 Jul 2022 10:46:36 +0000
Message-ID: <173949.rc917253819@nixpkgs.nixlore.dev>
In-Reply-To: <173949.patch.ed7117384161@nixpkgs.nixlore.dev>
References: <173949@nixpkgs.nixlore.dev> <173949.patch.ed7117384161@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/173949#discussion_r917253819
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/tests/misc.nix b/lib/tests/misc.nix
> @@ -312,6 +312,73 @@ runTests {
> [...]
> +    (0 == toIntBase10 " 000000 ")
> +  ];
> +
> +  testToIntBase10Fails = testAllTrue [
> +    ( builtins.tryEval (toIntBase10 "") == { success = false; value = false; } )
> +    ( builtins.tryEval (toIntBase10 "123 123") == { success = false; value = false; } )
> +    ( builtins.tryEval (toIntBase10 "0 123") == { success = false; value = false; } )
> +    ( builtins.tryEval (toIntBase10 " 0d ") == { success = false; value = false; } )

```suggestion
    ( builtins.tryEval (toIntBase10 " 0d ") == { success = false; value = false; } )
    ( builtins.tryEval (toIntBase10 " d0 ") == { success = false; value = false; } )
    ( builtins.tryEval (toIntBase10 " 1d ") == { success = false; value = false; } )
```
