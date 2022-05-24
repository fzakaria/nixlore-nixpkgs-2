From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/s3backer: init
Date: Tue, 24 May 2022 17:53:58 +0000
Message-ID: <169835.rc880800489@nixpkgs.nixlore.dev>
In-Reply-To: <169835.patch.b934e52be903@nixpkgs.nixlore.dev>
References: <169835@nixpkgs.nixlore.dev> <169835.patch.b934e52be903@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/169835#discussion_r880800489
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/network-filesystems/s3backer.nix b/nixos/modules/services/network-filesystems/s3backer.nix
> @@ -0,0 +1,97 @@
> [...]
> +      '';
> +    };
> +  };
> +  config.systemd.services = mapAttrs' (name: mount:
> +    let options = [
> +          (if isNull mount.accessFile then "" else "--accessFile=${mount.accessFile}")
> +          (if mount.encrypt then "--encrypt" else "")
> +          (if isNull mount.passwordFile then "" else "--passwordFile=${mount.passwordFile}")

```suggestion
          (lib.optionalString mount.accessFile != null "--accessFile=${mount.accessFile}")
          (lib.optionalString  mount.encrypt then "--encrypt")
          (lib.optionalString mount.passwordFile != null "--passwordFile=${mount.passwordFile}")
```
