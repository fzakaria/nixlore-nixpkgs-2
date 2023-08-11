From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixos/dconf: support generating from attrs
Date: Fri, 11 Aug 2023 21:57:02 +0000
Message-ID: <234615.rc1291809710@nixpkgs.nixlore.dev>
In-Reply-To: <234615.rc1291803981@nixpkgs.nixlore.dev>
References: <234615@nixpkgs.nixlore.dev> <234615.rc1291803981@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/234615#discussion_r1291809710
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/gvariant.nix b/lib/gvariant.nix
> @@ -0,0 +1,266 @@
> [...]
> +      __toString = self:
> +        "@${self.type} [${concatMapStringsSep "," toString self.value}]";
> +    };
> +
> +  /* Returns the GVariant array from the given empty Nix list.
> +
> +     Type:
> +       mkEmptyArray :: String -> gvariant

Also

```suggestion
       mkEmptyArray :: String -> gvariant
       
     Example:
       # Creating an empty string array
       lib.gvariant.mkEmptyArray (lib.gvariant.type.string)
```
