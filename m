From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/rosetta: init module
Date: Fri, 25 Nov 2022 13:04:14 +0000
Message-ID: <202847.rc1032436479@nixpkgs.nixlore.dev>
In-Reply-To: <202847.patch.624ebdc10d47@nixpkgs.nixlore.dev>
References: <202847@nixpkgs.nixlore.dev> <202847.patch.624ebdc10d47@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/202847#discussion_r1032436479
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/virtualisation/rosetta.nix b/nixos/modules/virtualisation/rosetta.nix
> @@ -0,0 +1,49 @@
> [...]
> +in
> +{
> +  options = {
> +    virtualisation.rosetta.enable = lib.mkEnableOption (lib.mdDoc "Rosetta support");
> +
> +    virtualisation.rosetta.mountPoint = lib.mkOption {
> +      type = types.str;
> +      default = "/media/rosetta";

```suggestion
      default = "/run/rosetta";
      internal = true;
```
