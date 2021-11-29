From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] bikeshed: init at 3.3.2 & its dependencies
Date: Mon, 29 Nov 2021 20:07:18 +0000
Message-ID: <147036.rc758697486@nixpkgs.nixlore.dev>
In-Reply-To: <147036.rc757456234@nixpkgs.nixlore.dev>
References: <147036@nixpkgs.nixlore.dev> <147036.rc757456234@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/147036#discussion_r758697486
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/bikeshed/default.nix b/pkgs/applications/misc/bikeshed/default.nix
> @@ -0,0 +1,72 @@
> [...]
> +    pygments
> +    requests
> +    result
> +    setuptools
> +    tenacity
> +    widlparser
> +  ];
> +

Can you try
```nix
checkPhase = ''
  $out/bin/bikeshed test
'';
```
?

https://github.com/tabatkins/bikeshed/blob/main/.github/workflows/ci.yml#L36-L37
