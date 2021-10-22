From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python3Packages.pysmart: init at 1.1.0
Date: Fri, 22 Oct 2021 13:16:50 +0000
Message-ID: <142203.rc734531906@nixpkgs.nixlore.dev>
In-Reply-To: <142203.patch.9b2bd68adc24@nixpkgs.nixlore.dev>
References: <142203@nixpkgs.nixlore.dev> <142203.patch.9b2bd68adc24@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/142203#discussion_r734531906
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pysmart/default.nix b/pkgs/development/python-modules/pysmart/default.nix
> @@ -0,0 +1,37 @@
> [...]
> +    repo = "py-SMART";
> +    rev = "v${version}";
> +    sha256 = "sha256-e46ALiYg0Db/gOzqLmVc1vi9ObhfxzqwfQk9/9pz+r0=";
> +  };
> +
> +  postPatch = ''
> +    substituteInPlace pySMART/utils.py \
> +      --replace "which('smartctl')" "\"${smartmontools}/bin/smartctl\""

```suggestion
      --replace "which('smartctl')" '"${smartmontools}/bin/smartctl"'
```
