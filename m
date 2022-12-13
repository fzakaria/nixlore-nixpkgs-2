From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/atuin: init module
Date: Tue, 13 Dec 2022 16:54:53 +0000
Message-ID: <205712.rc1047440726@nixpkgs.nixlore.dev>
In-Reply-To: <205712.patch.a935888d4523@nixpkgs.nixlore.dev>
References: <205712@nixpkgs.nixlore.dev> <205712.patch.a935888d4523@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/205712#discussion_r1047440726
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/atuin.nix b/nixos/modules/services/misc/atuin.nix
> @@ -0,0 +1,87 @@
> [...]
> +{
> +  options = {
> +    services.atuin = {
> +      enable = mkEnableOption (mdDoc "Enable server for shell history sync with atuin.");
> +
> +      openRegistration = mkOption {
> +        type = types.bool;
> +        default = true;

Not sure about this. You want to turn it off after registering your accounts to prevent randoms from loading their history into your instance.
