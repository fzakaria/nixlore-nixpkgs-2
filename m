From: "pennae" <pennae@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixpkgs/NixOS manuals: devmode feature
Date: Thu, 13 Jul 2023 15:38:34 +0000
Message-ID: <243062.rc1262741002@nixpkgs.nixlore.dev>
In-Reply-To: <243062.patch.a064709342b6@nixpkgs.nixlore.dev>
References: <243062@nixpkgs.nixlore.dev> <243062.patch.a064709342b6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/243062#discussion_r1262741002
X-GitHub-Login: pennae
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/nix/web-devmode.nix b/pkgs/tools/nix/web-devmode.nix
> @@ -0,0 +1,83 @@
> [...]
> +
> +    # `--no-out-link`: changes to pwd trigger build (infinite rebuild loop)
> +    result=$(nix-build ${buildArgs} --no-out-link)
> +
> +    # setting permissions to be able to clean up
> +    ${lib.getBin pkgs.rsync}/bin/rsync \
> +      --recursive \
> +      --chmod=u=rwx \

```suggestion
      --chmod=u=rwX \
```
better not set all files to executable
