From: "Atemu" <Atemu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] nixos/monado: init
Date: Sun, 23 Jul 2023 17:18:46 +0000
Message-ID: <245005.rc1271483083@nixpkgs.nixlore.dev>
In-Reply-To: <245005.patch.3f7e9baeebab@nixpkgs.nixlore.dev>
References: <245005@nixpkgs.nixlore.dev> <245005.patch.3f7e9baeebab@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/245005#discussion_r1271483083
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/hardware/monado.nix b/nixos/modules/services/hardware/monado.nix
> @@ -0,0 +1,71 @@
> [...]
> +  inherit (lib.modules) mkIf;
> +  inherit (lib.options) mkEnableOption mkPackageOption;
> +
> +  cfg = config.services.monado;
> +in
> +{
> +  options.services.monado = {
> +    enable = mkEnableOption "monado";

How exactly does this service work? I think it'd be a good idea to give the user a hint of what to do after enabling this.

Do you need to trigger monado to run with a command? By starting its service manually? Or does it start at login automatically?

I feel like that sort of thing should be explained in the description here. I'd just `// { description = ...; }` it.
