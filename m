From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixos/dconf: support generating from attrs
Date: Fri, 11 Aug 2023 21:59:20 +0000
Message-ID: <234615.rc1291812287@nixpkgs.nixlore.dev>
In-Reply-To: <234615.patch.da614d98e954@nixpkgs.nixlore.dev>
References: <234615@nixpkgs.nixlore.dev> <234615.patch.da614d98e954@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/234615#discussion_r1291812287
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/gvariant.nix b/lib/gvariant.nix
> @@ -0,0 +1,266 @@
> [...]
> +  mkPrimitive = t: v: {
> +    _type = "gvariant";
> +    type = t;
> +    value = v;
> +    __toString = self: "@${self.type} ${toString self.value}"; # https://docs.gtk.org/glib/gvariant-text.html
> +  };
> +
> +  type = {

It would be nice to document this as well. Not sure if nixdoc supports non-functions though.
