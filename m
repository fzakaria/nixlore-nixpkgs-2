From: "pennae" <pennae@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/howdy: init
Date: Sat, 04 Mar 2023 18:24:16 +0000
Message-ID: <216245.rc1125511562@nixpkgs.nixlore.dev>
In-Reply-To: <216245.patch.beea11b99e0e@nixpkgs.nixlore.dev>
References: <216245@nixpkgs.nixlore.dev> <216245.patch.beea11b99e0e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/216245#discussion_r1125511562
X-GitHub-Login: pennae
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/linux-enable-ir-emitter.nix b/nixos/modules/services/misc/linux-enable-ir-emitter.nix
> @@ -0,0 +1,52 @@
> [...]
> +{
> +  options = {
> +    services.linux-enable-ir-emitter = {
> +      enable = mkEnableOption (mdDoc ''
> +        Linux Enable IR Emitter. Designed to be used with the Howdy facial
> +        authentication. After enabling the service, configure the emitter
> +        with `sudo linux-enable-ir-emitter configure`.
> +      '');

this will render with `. .` at the end. the text is also kind of weird (having "enable" twice withing three words). maybe something like this? not entirely sure tbh.
```suggestion
      enable = mkEnableOption (mdDoc "") // {
        description = mdDoc ''
          Whether to enable IR emitter hardware. Designed to be used with the Howdy facial
          authentication. After enabling the service, configure the emitter
          with `sudo linux-enable-ir-emitter configure`.
        '';
      };
```
