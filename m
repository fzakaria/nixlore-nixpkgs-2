From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] souffle: 2.0.2 -> 2.1
Date: Wed, 25 Aug 2021 22:12:42 +0000
Message-ID: <135688.rc696149379@nixpkgs.nixlore.dev>
In-Reply-To: <135688.patch.b128655c6285@nixpkgs.nixlore.dev>
References: <135688@nixpkgs.nixlore.dev> <135688.patch.b128655c6285@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/135688#discussion_r696149379
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/souffle/default.nix b/pkgs/development/compilers/souffle/default.nix
> @@ -10,31 +10,30 @@ let
> [...]
> -      --replace '-Werror' '-Werror -Wno-error=deprecated -Wno-error=other'
> +  patches = [ ./bash-completion-dir.patch ];
>  
> -    substituteInPlace configure.ac \
> -      --replace "m4_esyscmd([git describe --tags --always | tr -d '\n'])" "${version}"
> +  # sic: The Soufflé CMakeLists.txt really does contain 'UNKOWN'. When bumping
> +  # this package, check that this is still true.
> +  prePatch = ''

```suggestion
  postPatch = ''
```
