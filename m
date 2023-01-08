From: "IvarWithoutBones" <IvarWithoutBones@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] shipwright: init at 7.0.2
Date: Sun, 08 Jan 2023 16:32:20 +0000
Message-ID: <207770.rc1064170241@nixpkgs.nixlore.dev>
In-Reply-To: <207770.patch.02ea919a89de@nixpkgs.nixlore.dev>
References: <207770@nixpkgs.nixlore.dev> <207770.patch.02ea919a89de@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/207770#discussion_r1064170241
X-GitHub-Login: IvarWithoutBones
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/shipwright/default.nix b/pkgs/games/shipwright/default.nix
> @@ -0,0 +1,223 @@
> [...]
> +  }
> +}:
> +
> +let
> +  isMqVariant = lib.hasSuffix "mq" romVariant;
> +in
> +
> +assert lib.assertMsg (!(isMqVariant && enableDualMqRom)) "The enableDualMqRom option is mutually exclusive with a master quest romVariant.";

```suggestion
assert lib.assertMsg (!(isMqVariant && enableDualMqRom)) "The enableDualMqRom option is mutually exclusive with the master quest romVariant '${romVariant}'.";
```
