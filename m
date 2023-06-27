From: "nikstur" <nikstur@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] esdm: init at 0.6.0
Date: Tue, 27 Jun 2023 10:46:41 +0000
Message-ID: <238777.rc1243536788@nixpkgs.nixlore.dev>
In-Reply-To: <238777.patch.9d6cd34766b6@nixpkgs.nixlore.dev>
References: <238777@nixpkgs.nixlore.dev> <238777.patch.9d6cd34766b6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/238777#discussion_r1243536788
X-GitHub-Login: nikstur
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/security/esdm.nix b/nixos/modules/services/security/esdm.nix
> @@ -0,0 +1,138 @@
> [...]
> +  config = lib.mkIf cfg.enable (
> +    lib.mkMerge [
> +      ({
> +        systemd.packages = [ cfg.package ];
> +
> +        assertions = lib.lists.singleton {
> +          assertion = linux_6_3 || cfg.kernelSupportEnable;
> +          message = "Expected kernel-version >= 6.3. got kernel-version:${kernelVersion}";

Does this mean `kernelSupportEnable` is only required if you are using a kernel older than 6.3? If so it should be reflected in the description of the option.

It would also be nice if you add to the warning that ESDM expects a certain version.
```suggestion
          message = "ESDM expects kernel version >= 6.3. got kernel version:${kernelVersion}";
```
