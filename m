From: "lopsided98" <lopsided98@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ifcfg: init at 0.23
Date: Wed, 19 Oct 2022 17:02:40 +0000
Message-ID: <164515.rc999727060@nixpkgs.nixlore.dev>
In-Reply-To: <164515.patch.da56430378f8@nixpkgs.nixlore.dev>
References: <164515@nixpkgs.nixlore.dev> <164515.patch.da56430378f8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/164515#discussion_r999727060
X-GitHub-Login: lopsided98
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/ifcfg/default.nix b/pkgs/development/python-modules/ifcfg/default.nix
> @@ -0,0 +1,38 @@
> [...]
> +    python
> +  ];
> +
> +  propagatedBuildInputs = [
> +    iproute2
> +  ];
> +
> +  pythonImportCheck = [ "ipcfg" ];

The attribute name is wrong (preventing the check from running) along with the wrong module name.
```suggestion
  pythonImportsCheck = [ "ifcfg" ];
```
