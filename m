From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixos/dconf: support generating from attrs
Date: Sun, 18 Jun 2023 15:59:27 +0000
Message-ID: <234615.rc1233330996@nixpkgs.nixlore.dev>
In-Reply-To: <234615.patch.da614d98e954@nixpkgs.nixlore.dev>
References: <234615@nixpkgs.nixlore.dev> <234615.patch.da614d98e954@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/234615#discussion_r1233330996
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/gvariant.nix b/lib/gvariant.nix
> @@ -0,0 +1,256 @@
> [...]
> +    };
> +
> +  /* Returns the GVariant dictionary entry from the given Nix list.
> +
> +     Type:
> +       isGVariant :: [Any] -> AttrSet
> +  */
> +  mkDictionaryEntry = elems:

Maybe we should make this take `{ name :: Any; value :: Any }` rather than a list to forbid constructing invalid entries with different number of elements. It will also more closely match to Nix attrset attributes.
