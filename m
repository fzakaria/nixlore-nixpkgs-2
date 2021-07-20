From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/swap: add options option
Date: Tue, 20 Jul 2021 06:46:25 +0000
Message-ID: <128032.rc672850129@nixpkgs.nixlore.dev>
In-Reply-To: <128032.patch.a3c5f0cba8fa@nixpkgs.nixlore.dev>
References: <128032@nixpkgs.nixlore.dev> <128032.patch.a3c5f0cba8fa@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/128032#discussion_r672850129
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/types.nix b/lib/types.nix
> @@ -287,6 +287,12 @@ rec {
>        merge = mergeEqualOption;
>      };
>  
> +    nonEmptyStr = elemType:
> +      let string = addCheck (x: str.check x && builtins.match "[ \t\n]*" x == null);
> +      in string // {
> +        description = "non-empty string " + string.description;

```suggestion
        description = "non-empty string";
```
