From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/direnv: init
Date: Fri, 07 Jul 2023 14:50:22 +0000
Message-ID: <241528.rc1255946692@nixpkgs.nixlore.dev>
In-Reply-To: <241528.patch.194a3a7d97d3@nixpkgs.nixlore.dev>
References: <241528@nixpkgs.nixlore.dev> <241528.patch.194a3a7d97d3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/241528#discussion_r1255946692
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/programs/direnv.nix b/nixos/modules/programs/direnv.nix
> @@ -0,0 +1,111 @@
> [...]
> +    nix.settings = lib.mkIf cfg.persistDerivations {
> +      keep-outputs = true;
> +      keep-derivations = true;
> +    };
> +
> +    environment = {
> +
> +      systemPackages = [pkgs.direnv];

Shouldn't we add something like :       

```nix
package = lib.mkPackageOptionMD pkgs "direnv" { };
```

In the configuration?
