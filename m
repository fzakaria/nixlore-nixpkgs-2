From: "IvarWithoutBones" <IvarWithoutBones@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python310Packages.gb-io: init at 0.1.0
Date: Wed, 23 Mar 2022 23:42:19 +0000
Message-ID: <163919.rc833805871@nixpkgs.nixlore.dev>
In-Reply-To: <163919.patch.77e1ad8f3a99@nixpkgs.nixlore.dev>
References: <163919@nixpkgs.nixlore.dev> <163919.patch.77e1ad8f3a99@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/163919#discussion_r833805871
X-GitHub-Login: IvarWithoutBones
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/gb-io/default.nix b/pkgs/development/python-modules/gb-io/default.nix
> @@ -0,0 +1,31 @@
> [...]
> +    repo = "gb-io.py";
> +    rev = "v${version}";
> +    sha256 = "0s0xm9x8lbcs7pw4bgxlqqhisgrs6g2a37bqkg91hjcz1qis1hl2";
> +  };
> +
> +  cargoDeps = rustPlatform.fetchCargoTarball {
> +    inherit src sourceRoot;
> +    name = "${pname}-${version}";

Bit nicer to read i think:
```suggestion
    name = "gb-io-${version}";
```
