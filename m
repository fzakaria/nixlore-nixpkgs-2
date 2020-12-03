From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.coremltools: init at 4.1
Date: Thu, 03 Dec 2020 23:29:12 +0000
Message-ID: <105834.rc535722210@nixpkgs.nixlore.dev>
In-Reply-To: <105834.patch.daccb09d6092@nixpkgs.nixlore.dev>
References: <105834@nixpkgs.nixlore.dev> <105834.patch.daccb09d6092@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/105834#discussion_r535722210
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/coremltools/default.nix b/pkgs/development/python-modules/coremltools/default.nix
> @@ -0,0 +1,77 @@
> [...]
> +    pytorch
> +    scikitlearn
> +    torchvision
> +  ];
> +
> +  # skip tests which require downloaded models or macOS
> +  checkPhase = ''
> +    pytest -k "not (

Please use pytestCheckHook together with disabledTests.
