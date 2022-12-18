From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/webhook: add support for a webhook service option
Date: Sun, 18 Dec 2022 15:10:06 +0000
Message-ID: <205636.rc1051619411@nixpkgs.nixlore.dev>
In-Reply-To: <205636.rc1051495084@nixpkgs.nixlore.dev>
References: <205636@nixpkgs.nixlore.dev> <205636.rc1051495084@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/205636#discussion_r1051619411
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/webhook.nix b/nixos/modules/services/networking/webhook.nix
> @@ -0,0 +1,221 @@
> [...]
> +  # We might merge with "or" (perhaps?), but until then, allow only a single definition.
> +  typeTriggerRule = types.uniq types.attrs;
> +
> +in {
> +  options = {
> +    services.webhook = {
> +      enable = mkEnableOption (mdDoc ''
> +        [Webhook] is server written in Go, that allows you to create HTTP endpoints (hooks),

You could build the manual locally: https://nixos.org/manual/nixos/unstable/#chap-contributing
I don't know if search.nixos.org has extra demands. @ncfavier?
