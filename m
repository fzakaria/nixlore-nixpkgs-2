From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixos/dconf: support generating from attrs
Date: Fri, 11 Aug 2023 22:06:52 +0000
Message-ID: <234615.rc1291816593@nixpkgs.nixlore.dev>
In-Reply-To: <234615.patch.da614d98e954@nixpkgs.nixlore.dev>
References: <234615@nixpkgs.nixlore.dev> <234615.patch.da614d98e954@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/234615#discussion_r1291816593
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/gvariant.nix b/lib/gvariant.nix
> @@ -0,0 +1,266 @@
> [...]
> +    in mkPrimitive type.variant gvarElem // {
> +      __toString = self: "<${toString self.value}>";
> +    };
> +
> +  /* Returns the GVariant dictionary entry from the given key and value.
> +
> +     Type:
> +       mkDictionaryEntry :: Any -> Any -> gvariant

There was a [question about this on discourse](https://discourse.nixos.org/t/write-key-value-using-lib-hm-gvariant-for-home-manager/31234) so we should probably include examples for the more abstract constructors:

```suggestion
       mkDictionaryEntry :: Any -> Any -> gvariant
       
     Example:
       # A dictionary describing an Epiphany’s search provider
       [
         (lib.gvariant.mkDictionaryEntry "url" (lib.gvariant.mkVariant "https://duckduckgo.com/?q=%s&t=epiphany"))
         (lib.gvariant.mkDictionaryEntry "bang" (lib.gvariant.mkVariant "!d"))
         (lib.gvariant.mkDictionaryEntry "name" (lib.gvariant.mkVariant "DuckDuckGo"))
       ]
```
