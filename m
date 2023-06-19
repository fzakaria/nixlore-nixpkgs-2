From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixos/dconf: support generating from attrs
Date: Mon, 19 Jun 2023 08:41:29 +0000
Message-ID: <234615.rc1233722649@nixpkgs.nixlore.dev>
In-Reply-To: <234615.patch.da614d98e954@nixpkgs.nixlore.dev>
References: <234615@nixpkgs.nixlore.dev> <234615.patch.da614d98e954@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/234615#discussion_r1233722649
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/gvariant.nix b/lib/gvariant.nix
> @@ -0,0 +1,262 @@
> [...]
> +    in mkPrimitive type.variant gvarElem // {
> +      __toString = self: "<${toString self.value}>";
> +    };
> +
> +  /* Returns the GVariant dictionary entry from the given Nix list.
> +
> +     Type:
> +       mkDictionaryEntry :: { name :: Any; value :: Any } -> gvariant

The curried form is also an option but in that case the type annotation should also reflect that (`Any -> Any -> gvariant`).
