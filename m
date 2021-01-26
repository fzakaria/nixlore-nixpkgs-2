From: "midchildan" <midchildan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/step-ca: Adding module for step-ca.
Date: Tue, 26 Jan 2021 13:39:56 +0000
Message-ID: <110822.rc564516284@nixpkgs.nixlore.dev>
In-Reply-To: <110822.patch.ddd8849c8273@nixpkgs.nixlore.dev>
References: <110822@nixpkgs.nixlore.dev> <110822.patch.ddd8849c8273@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/110822#discussion_r564516284
X-GitHub-Login: midchildan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/security/step-ca.nix b/nixos/modules/services/security/step-ca.nix
> @@ -0,0 +1,113 @@
> +{ config, lib, pkgs, ... }:
> +
> +let cfg = config.services.step-ca;
> +
> +in {
> +  options = {
> +    services.step-ca = {
> +      enable = lib.mkEnableOption "Step CA PKI Server.";

Periods should be excluded when using `mkEnableOption`. `mkEnableOption` is a simple wrapper around `mkOption`, and it already includes a period in the `description`.

https://github.com/NixOS/nixpkgs/blob/13a6565c4c5fd34c4dcaf3fc06471a49e100b8ab/lib/options.nix#L92-L99
