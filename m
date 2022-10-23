From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rpki-client: init at 8.0
Date: Sun, 23 Oct 2022 23:27:21 +0000
Message-ID: <197445.rc1002789699@nixpkgs.nixlore.dev>
In-Reply-To: <197445.patch.03e9f77a167a@nixpkgs.nixlore.dev>
References: <197445@nixpkgs.nixlore.dev> <197445.patch.03e9f77a167a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/197445#discussion_r1002789699
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/rpki-client.nix b/nixos/modules/services/networking/rpki-client.nix
> @@ -0,0 +1,108 @@
> [...]
> +    ++ cfg.additional-tals;
> +in {
> +  options = {
> +    services.rpki-client = {
> +      enable = mkEnableOption (lib.mdDoc "Enable OpenBSD rpki-client");
> +
> +      package = mkOption {
> +        description = (lib.mdDoc "OpenBSD rpki-client");

```suggestion
        description = lib.mdDoc "OpenBSD rpki-client";
```
We don't need these. Please remove them in similar places, too.
