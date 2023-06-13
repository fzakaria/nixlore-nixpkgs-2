From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixos/dconf: support generating from attrs
Date: Tue, 13 Jun 2023 00:02:35 +0000
Message-ID: <234615.rc1227354686@nixpkgs.nixlore.dev>
In-Reply-To: <234615.patch.da614d98e954@nixpkgs.nixlore.dev>
References: <234615@nixpkgs.nixlore.dev> <234615.patch.da614d98e954@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/234615#discussion_r1227354686
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/gvariant.nix b/lib/gvariant.nix
> @@ -0,0 +1,181 @@
> [...]
> +    else if builtins.isFloat v then
> +      double
> +    else if builtins.isString v then
> +      string
> +    else if builtins.isList v then
> +      let elemType = elemTypeOf v;
> +      in if elemType == "" then "" else arrayOf elemType
> +    else if builtins.isAttrs v && v ? type then

Maybe we should change the name of `type` attribute to `gvariantFormatString` (e.g. in `mkPrimitive`). Or at least add a `v._type or null == "gvariant"` condition here.
