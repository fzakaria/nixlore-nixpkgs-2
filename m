From: "RaitoBezarius" <RaitoBezarius@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] esdm: init at 0.6.0
Date: Mon, 03 Jul 2023 11:01:09 +0000
Message-ID: <238777.rc1250704696@nixpkgs.nixlore.dev>
In-Reply-To: <238777.patch.9d6cd34766b6@nixpkgs.nixlore.dev>
References: <238777@nixpkgs.nixlore.dev> <238777.patch.9d6cd34766b6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/238777#discussion_r1250704696
X-GitHub-Login: RaitoBezarius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/security/esdm.nix b/nixos/modules/services/security/esdm.nix
> @@ -0,0 +1,138 @@
> [...]
> +    lib.mkMerge [
> +      ({
> +        systemd.packages = [ cfg.package ];
> +      })
> +      (lib.mkIf cfg.kernelSupportEnable {
> +        assertions = lib.lists.singleton {
> +          assertion = isAtLeastLinux63;
> +          message = "ESDM expects kernel version >= 6.3. got kernelversion:${kernelVersion}";

```suggestion
          message = "ESDM expects kernel version >= 6.3. current kernel version: ${kernelVersion}";
```
