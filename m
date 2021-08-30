From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] abuild: init at 3.7.0
Date: Mon, 30 Aug 2021 12:30:17 +0000
Message-ID: <136089.rc698445466@nixpkgs.nixlore.dev>
In-Reply-To: <136089.patch.fdad7052146e@nixpkgs.nixlore.dev>
References: <136089@nixpkgs.nixlore.dev> <136089.patch.fdad7052146e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/136089#discussion_r698445466
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/abuild/default.nix b/pkgs/development/tools/abuild/default.nix
> @@ -0,0 +1,54 @@
> [...]
> +  ];
> +
> +  patchPhase = ''
> +    substituteInPlace ./Makefile \
> +      --replace '-Werror' '-Wno-error'
> +  '';
> +
> +  preInstall = "export DESTDIR=$out";

Can you try the following:

```suggestion
  installFlags = [ "DESTDIR=($out)" ]]
```
