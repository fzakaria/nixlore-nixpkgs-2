From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] treewide: use optionalString instead of 'then ""'
Date: Mon, 26 Jun 2023 07:12:09 +0000
Message-ID: <239624.rc1241726829@nixpkgs.nixlore.dev>
In-Reply-To: <239624.patch.e77073724136@nixpkgs.nixlore.dev>
References: <239624@nixpkgs.nixlore.dev> <239624.patch.e77073724136@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/239624#discussion_r1241726829
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/libreswan.nix b/nixos/modules/services/networking/libreswan.nix
> @@ -14,8 +14,8 @@ let
>      nonchars = filter (x : !(elem x.value chars))
>                 (imap0 (i: v: {ind = i; value = v;}) (stringToCharacters str));
>    in
> -    if length nonchars == 0 then ""
> -    else substring (head nonchars).ind (add 1 (sub (last nonchars).ind (head nonchars).ind)) str;
> +    lib.optionalString (length nonchars != 0)

```suggestion
    lib.optionalString (nonchars != [ ])
```
