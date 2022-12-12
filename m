From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/webhook: add support for a webhook service option
Date: Mon, 12 Dec 2022 00:44:25 +0000
Message-ID: <205636.rc1045328832@nixpkgs.nixlore.dev>
In-Reply-To: <205636.patch.e8e932bc8071@nixpkgs.nixlore.dev>
References: <205636@nixpkgs.nixlore.dev> <205636.patch.e8e932bc8071@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/205636#discussion_r1045328832
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/webhook.nix b/nixos/modules/services/networking/webhook.nix
> @@ -0,0 +1,189 @@
> [...]
> +  hooksFile = pkgs.writeText "webhook-config" (
> +    builtins.toJSON (
> +      builtins.attrValues cfg.hooks
> +    )
> +  );
> +
> +  # Todo: more expressive type?
> +  typeTriggerRule = types.attrs;

```suggestion
  # https://github.com/adnanh/webhook/blob/master/docs/Hook-Rules.md
  # We might merge with "or" (perhaps?), but until then, allow only a single definition.
  typeTriggerRule = types.uniq types.attrs;
```
