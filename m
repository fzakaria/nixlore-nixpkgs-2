From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lib/bit-representation: init
Date: Tue, 03 Oct 2023 20:24:29 +0000
Message-ID: <258834.rc1344695700@nixpkgs.nixlore.dev>
In-Reply-To: <258834@nixpkgs.nixlore.dev>
References: <258834@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/258834#discussion_r1344695700
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/bit-representation.nix b/lib/bit-representation.nix
> @@ -0,0 +1,106 @@
> [...]
> +    nonEmptyChars = (lib.filter (c: c != "")) chars;
> +    charValues = map (c: mapping.${c} or errInvalidChar) nonEmptyChars;
> +    reversedChars = lib.reverseList charValues;
> +
> +    convertChars = charList:
> +      if charList == []
> +        then 0
> +        else (mappingMultiplier * (convertChars (lib.tail charList))) + (lib.head charList);

```suggestion
      if charList == []
      then 0
      else (mappingMultiplier * (convertChars (lib.tail charList))) + (lib.head charList);
```
