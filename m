From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixos/dconf: support generating from attrs
Date: Sun, 18 Jun 2023 15:48:23 +0000
Message-ID: <234615.rc1233328826@nixpkgs.nixlore.dev>
In-Reply-To: <234615.patch.da614d98e954@nixpkgs.nixlore.dev>
References: <234615@nixpkgs.nixlore.dev> <234615.patch.da614d98e954@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/234615#discussion_r1233328826
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/gvariant.nix b/lib/gvariant.nix
> @@ -0,0 +1,256 @@
> [...]
> +
> +  inherit type isGVariant;
> +
> +  /* Returns the GVariant value that most closely matches the given Nix
> +     value. If no GVariant value can be found then `null` is returned.
> +
> +     Type:
> +       isGVariant :: Any -> AttrSet

Also the fact that our GVariant representation is an AttrSet should probably be considered an implementation detail. Maybe use `Any -> gvariant`.
