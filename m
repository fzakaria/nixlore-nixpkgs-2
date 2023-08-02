From: "tjni" <tjni@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/23] Switch to PyPA build, installer, and flit-core to build Python packages
Date: Wed, 02 Aug 2023 17:58:00 +0000
Message-ID: <245509.rc1282247402@nixpkgs.nixlore.dev>
In-Reply-To: <245509.rc1281942849@nixpkgs.nixlore.dev>
References: <245509@nixpkgs.nixlore.dev> <245509.rc1281942849@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/245509#discussion_r1282247402
X-GitHub-Login: tjni
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/colour/default.nix b/pkgs/development/python-modules/colour/default.nix
> @@ -1,15 +1,39 @@
> [...]
> +  nativeCheckInputs = [
> +    nose3
> +  ];
> +
> +  checkPhase = ''
> +    runHook preCheck
> +
> +    nosetests -sx .

Thank you for the poke. It didn't when I tried initially, but I took a closer look and found it just needs some flags.
