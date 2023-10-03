From: "h7x4" <h7x4@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] {,nixos/}rkvm: init
Date: Tue, 03 Oct 2023 07:53:56 +0000
Message-ID: <250792.rc1343659191@nixpkgs.nixlore.dev>
In-Reply-To: <250792.patch.f3ad4def37a2@nixpkgs.nixlore.dev>
References: <250792@nixpkgs.nixlore.dev> <250792.patch.f3ad4def37a2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/250792#discussion_r1343659191
X-GitHub-Login: h7x4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/rkvm.nix b/nixos/modules/services/misc/rkvm.nix
> @@ -0,0 +1,168 @@
> [...]
> +in
> +{
> +  meta.maintainers = with maintainers; [ ckie ];
> +
> +  options.services.rkvm = {
> +    enable = mkOption {
> +      default = cfg.server.enable || cfg.client.enable;
> +      defaultText = literalExpression "cfg.server.enable || cfg.client.enable";

Correct me if I'm wrong, but I thought that part of the reason to have `defaultText` was to avoid exposing internal shorthands like `cfg` to the manual?

I would've expected this to say

```nix
defaultText = literalExpression "config.services.rkvm.server.enable || config.services.rkvm.client.enable";
```

It also seems common to do this using `options`:

```nix
opt = options.services.rkvm;

...

defaultText = literalExpression "config.${opt.server.enable} || config.${opt.client.enable}";
```
