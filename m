From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] optparse-bash: Init at 2021-06-13
Date: Thu, 06 May 2021 21:17:43 +0000
Message-ID: <121937.rc627770537@nixpkgs.nixlore.dev>
In-Reply-To: <121937.patch.7fc7a59e3c9c@nixpkgs.nixlore.dev>
References: <121937@nixpkgs.nixlore.dev> <121937.patch.7fc7a59e3c9c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/121937#discussion_r627770537
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/optparse-bash/default.nix b/pkgs/development/libraries/optparse-bash/default.nix
> @@ -0,0 +1,39 @@
> [...]
> +
> +  outputs = [ "out" "lib" ];
> +
> +  installPhase = ''
> +    mkdir -p $lib/libexec
> +    mv optparse.bash $lib/libexec/
> +    mkdir -p $out/bin
> +    ln -s $lib/libexec/optparse.bash $out/bin/optparse.bash

```suggestion
    ln -s $lib/libexec/optparse.bash $out/bin/optparse
```


file in bin have usually no extension.
