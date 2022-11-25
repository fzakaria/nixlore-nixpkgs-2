From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/rosetta: init module
Date: Fri, 25 Nov 2022 12:55:26 +0000
Message-ID: <202847.rc1032429513@nixpkgs.nixlore.dev>
In-Reply-To: <202847.patch.624ebdc10d47@nixpkgs.nixlore.dev>
References: <202847@nixpkgs.nixlore.dev> <202847.patch.624ebdc10d47@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/202847#discussion_r1032429513
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/virtualisation/rosetta.nix b/nixos/modules/virtualisation/rosetta.nix
> @@ -0,0 +1,49 @@
> [...]
> +
> +let
> +  cfg = config.virtualisation.rosetta;
> +  inherit (lib) types;
> +in
> +{
> +  options = {
> +    virtualisation.rosetta.enable = lib.mkEnableOption (lib.mdDoc "Rosetta support");

```suggestion
    virtualisation.rosetta.enable = lib.mkOption {
      type = types.bool;
      default = false;
      description = lib.mdDoc ''
        Whether to enable [Rosetta](https://developer.apple.com/documentation/apple-silicon/about-the-rosetta-translation-environment) support.

        This requires the system to be a virtualisation guest on an Applice Silicon host.

        The default settings are suitable for the [UTM](https://docs.getutm.app/) virtualisation [package](https://search.nixos.org/packages?channel=22.11&show=utm&from=0&size=1&sort=relevance&type=packages&query=utm).
      '';
    };
```
