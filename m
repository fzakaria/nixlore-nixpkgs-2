From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.prodict: init at 0.8.6
Date: Fri, 18 Nov 2022 06:39:07 +0000
Message-ID: <189748.rc1026075282@nixpkgs.nixlore.dev>
In-Reply-To: <189748.patch.1ea076247f76@nixpkgs.nixlore.dev>
References: <189748@nixpkgs.nixlore.dev> <189748.patch.1ea076247f76@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/189748#discussion_r1026075282
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/prodict/default.nix b/pkgs/development/python-modules/prodict/default.nix
> @@ -0,0 +1,35 @@
> [...]
> +    owner = "ramazanpolat";
> +    repo = pname;
> +    rev = version;
> +    hash = "sha256-c46JEQFg4KRwerqpMSgh6+tYRpKTOX02Lzsq4/meS3o=";
> +  };
> +
> +  # make setuptools happy on case-sensitive filesystems
> +  postPatch = ''if [[ ! -f README.md ]]; then mv README.MD README.md; fi'';

```suggestion
  postPatch = ''
    # fix filename for case-sensitive filesystems
    mv README.MD README.md
  '';
```
lets make this unconditional
