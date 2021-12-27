From: "pennae" <pennae@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/webhook: init
Date: Mon, 27 Dec 2021 15:55:38 +0000
Message-ID: <152333.rc775555941@nixpkgs.nixlore.dev>
In-Reply-To: <152333.patch.37e759d9c861@nixpkgs.nixlore.dev>
References: <152333@nixpkgs.nixlore.dev> <152333.patch.37e759d9c861@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/152333#discussion_r775555941
X-GitHub-Login: pennae
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-servers/webhook.nix b/nixos/modules/services/web-servers/webhook.nix
> @@ -0,0 +1,89 @@
> [...]
> +in {
> +  options.services.webhook = {
> +
> +    enable = mkEnableOption "the webhook service";
> +
> +    user = mkOption {
> +      default = null;
> +      description = "User webhook service runs as. If null, it will default to `webhook`";

description sadly aren't markdown (yet), but docbook.
```suggestion
      description = ''
        User the webhook service runs as. If <literal>null</literal>,
        it will create and use a user named <literal>"webhook"</literal>.
      '';
```
also applies to `group`
