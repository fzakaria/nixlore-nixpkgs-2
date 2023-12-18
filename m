From: "Atemu" <Atemu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] nixos/monado: init
Date: Mon, 18 Dec 2023 19:00:02 +0000
Message-ID: <245005.rc1430540757@nixpkgs.nixlore.dev>
In-Reply-To: <245005.patch.3f7e9baeebab@nixpkgs.nixlore.dev>
References: <245005@nixpkgs.nixlore.dev> <245005.patch.3f7e9baeebab@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/245005#discussion_r1430540757
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/hardware/monado.nix b/nixos/modules/services/hardware/monado.nix
> @@ -0,0 +1,86 @@
> [...]
> +in
> +{
> +  options.services.monado = {
> +    enable = mkEnableOption "Monado wrapper and user service";
> +
> +    package = mkPackageOption pkgs "monado" { };
> +
> +    defaultRuntime = mkEnableOption "" // {

Nit: This is a pattern I recently discovered:

```suggestion
    defaultRuntime = mkEnableOption "" // mkOption {
```

(Preserves attribute checking.)
