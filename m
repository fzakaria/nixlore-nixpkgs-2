From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ols: init at nightly-2023-05-18
Date: Thu, 29 Jun 2023 14:11:55 +0000
Message-ID: <240134.rc1246679573@nixpkgs.nixlore.dev>
In-Reply-To: <240134.patch.a83d76a28743@nixpkgs.nixlore.dev>
References: <240134@nixpkgs.nixlore.dev> <240134.patch.a83d76a28743@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/240134#discussion_r1246679573
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/ols/default.nix b/pkgs/development/tools/ols/default.nix
> @@ -0,0 +1,43 @@
> [...]
> +  ];
> +
> +  postPatch = ''
> +    patchShebangs build.sh
> +  '';
> +
> +  buildPhase = ''
> +    ./build.sh

```suggestion
    odin build src/ -collection:shared=src -out:ols -o:speed
```
this sounds like it is going to do native optimisation. We must turn this off.
