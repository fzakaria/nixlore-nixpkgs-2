From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] Bring back `types.functionTo`
Date: Tue, 26 Jan 2021 22:04:53 +0000
Message-ID: <110707.rc564865587@nixpkgs.nixlore.dev>
In-Reply-To: <110707.patch.c2f3556dc75e@nixpkgs.nixlore.dev>
References: <110707@nixpkgs.nixlore.dev> <110707.patch.c2f3556dc75e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/110707#discussion_r564865587
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/tests/modules.sh b/lib/tests/modules.sh
> @@ -262,6 +262,13 @@ checkConfigOutput true config.value.mkbefore ./types-anything/mk-mods.nix
>  checkConfigOutput 1 config.value.nested.foo ./types-anything/mk-mods.nix
>  checkConfigOutput baz config.value.nested.bar.baz ./types-anything/mk-mods.nix
>  
> +## types.functionTo
> +checkConfigOutput "input is input" config.result ./functionTo/trivial.nix
> +checkConfigOutput "a b" config.result ./functionTo/merging-list.nix
> +checkConfigError 'A definition for option .fun. is not of type .string.. Definition values:\n- In .*wrong-type.nix' config.result ./functionTo/wrong-type.nix

Not sure if this pattern is valid. Details below.

```suggestion
checkConfigError 'A definition for option .fun.[function body]. is not of type .string.. Definition values:\n- In .*wrong-type.nix' config.result ./functionTo/wrong-type.nix
```
