From: "pennae" <pennae@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/modules/misc/wordlist: init
Date: Mon, 07 Feb 2022 07:43:26 +0000
Message-ID: <158034.rc800382038@nixpkgs.nixlore.dev>
In-Reply-To: <158034.patch.787219edafa4@nixpkgs.nixlore.dev>
References: <158034@nixpkgs.nixlore.dev> <158034.patch.787219edafa4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/158034#discussion_r800382038
X-GitHub-Login: pennae
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/misc/wordlist.nix b/nixos/modules/misc/wordlist.nix
> @@ -0,0 +1,116 @@
> [...]
> +    };
> +
> +    source = mkOption {
> +      type = types.oneOf [
> +        types.str
> +        types.nonEmptyListOf (
> +          taggedSourceType
> +        )

```suggestion
        (types.nonEmptyListOf taggedSourceType)
```
that's the error you were asking about on matrix. as it stands this is a list of three elements, not two.
