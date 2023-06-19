From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixos/dconf: support generating from attrs
Date: Mon, 19 Jun 2023 08:01:20 +0000
Message-ID: <234615.rc1233674937@nixpkgs.nixlore.dev>
In-Reply-To: <234615.rc1233330996@nixpkgs.nixlore.dev>
References: <234615@nixpkgs.nixlore.dev> <234615.rc1233330996@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/234615#discussion_r1233674937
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

They would be used when calling the function. We would require user to use `mkDictionaryEntry { name = "foo"; value = "bar"; }` rather than `mkDictionaryEntry [ "foo" "bar" ]`.
