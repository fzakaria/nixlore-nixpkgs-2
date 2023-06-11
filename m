From: "otavio" <otavio@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] treewide: use lib.optional instead of 'then []'
Date: Sun, 11 Jun 2023 14:55:53 +0000
Message-ID: <237083.rc1225835750@nixpkgs.nixlore.dev>
In-Reply-To: <237083.patch.a0697b7775c8@nixpkgs.nixlore.dev>
References: <237083@nixpkgs.nixlore.dev> <237083.patch.a0697b7775c8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/237083#discussion_r1225835750
X-GitHub-Login: otavio
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/common/resolver.nix b/nixos/tests/common/resolver.nix
> @@ -63,7 +63,7 @@
>              matched = builtins.match "[ \t]+(${reHost})(.*)" str;
>              continue = lib.singleton (lib.head matched)
>                      ++ matchAliases (lib.last matched);
> -          in if matched == null then [] else continue;
> +          in li.optional (matched != null) continue;

```suggestion
          in lib.optional (matched != null) continue;
```
