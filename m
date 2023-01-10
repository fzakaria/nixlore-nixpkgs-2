From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] terraspace: init at 2.2.3
Date: Tue, 10 Jan 2023 15:31:11 +0000
Message-ID: <210012.rc1065927496@nixpkgs.nixlore.dev>
In-Reply-To: <210012.patch.654b3afaf85d@nixpkgs.nixlore.dev>
References: <210012@nixpkgs.nixlore.dev> <210012.patch.654b3afaf85d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/210012#discussion_r1065927496
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/cluster/terraspace/default.nix b/pkgs/applications/networking/cluster/terraspace/default.nix
> @@ -0,0 +1,32 @@
> [...]
> +
> +  dontUnpack = true;
> +
> +  installPhase = ''
> +    mkdir -p $out/bin
> +    makeWrapper ${rubyEnv}/bin/terraspace $out/bin/terraspace
> +    wrapProgram $out/bin/terraspace \
> +      --prefix PATH : ${lib.makeBinPath [ ruby ]}

```suggestion
      --prefix PATH : ${lib.makeBinPath [ rubyEnv.ruby ]}
```
