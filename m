From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lib/strings/toShellVars: handle derivations as strings
Date: Sat, 07 May 2022 12:31:16 +0000
Message-ID: <171946.rc867347174@nixpkgs.nixlore.dev>
In-Reply-To: <171946.patch.4d2ea62d8211@nixpkgs.nixlore.dev>
References: <171946@nixpkgs.nixlore.dev> <171946.patch.4d2ea62d8211@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/171946#discussion_r867347174
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/tests/misc.nix b/lib/tests/misc.nix
> @@ -269,6 +269,7 @@ runTests {
>            strings
>            possibly newlines
>          '';
> +        drv.outPath = "/path";

What happens to a path expr?
Does `__toString` work?

```suggestion
        drv.outPath = "/path";
        drv.foo = "ignore drv attr";
        pathValue = ./misc.nix;
        stringable.__toString = _: "hello toString";
        stringable.foo = "ignore stringable attr";
```
