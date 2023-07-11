From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] omorfi: init at 0.9.9
Date: Tue, 11 Jul 2023 21:05:33 +0000
Message-ID: <238378.rc1260282060@nixpkgs.nixlore.dev>
In-Reply-To: <238378.patch.8d34b31b3179@nixpkgs.nixlore.dev>
References: <238378@nixpkgs.nixlore.dev> <238378.patch.8d34b31b3179@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/238378#discussion_r1260282060
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/omorfi/default.nix b/pkgs/development/python-modules/omorfi/default.nix
> @@ -0,0 +1,24 @@
> [...]
> +  inherit (pkgs.omorfi) src version;
> +
> +  pname = "omorfi";
> +  doCheck = false;
> +  propagatedBuildInputs = [
> +    hfst-python
> +  ];
> +  sourceRoot = "source/src/python";

```suggestion
  pname = "omorfi";
  inherit (pkgs.omorfi) src;

  sourceRoot = "source/src/python";

  propagatedBuildInputs = [
    hfst-python
  ];

  doCheck = false;
```
normally we would order the attributes like this.

Also doCheck should get a comment when they are disabled.

The repo has tests so I am wondering why they are disabled https://github.com/flammie/omorfi/tree/main/test
