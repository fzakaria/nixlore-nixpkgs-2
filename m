From: "tfc" <tfc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] NixOps test
Date: Mon, 18 Oct 2021 06:54:34 +0000
Message-ID: <142035.rc730617024@nixpkgs.nixlore.dev>
In-Reply-To: <142035.patch.c64881b6da47@nixpkgs.nixlore.dev>
References: <142035@nixpkgs.nixlore.dev> <142035.patch.c64881b6da47@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/142035#discussion_r730617024
X-GitHub-Login: tfc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/nixops/legacy/base-configuration.nix b/nixos/tests/nixops/legacy/base-configuration.nix
> @@ -0,0 +1,40 @@
> [...]
> +
> +  inherit (import ssh-keys pkgs)
> +    snakeOilPrivateKey snakeOilPublicKey;
> +in
> +{
> +  imports = [
> +    (nixpkgs + "/nixos/modules/virtualisation/qemu-vm.nix")
> +    (nixpkgs + "/nixos/modules/testing/test-instrumentation.nix")

i feel like the nixos config standard parameter `modulesPath` would be the most appropriate choice here.
