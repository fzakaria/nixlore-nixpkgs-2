From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] jdk: 15.0.1-ga -> 16+36
Date: Thu, 18 Mar 2021 12:48:01 +0000
Message-ID: <116717.rc596834780@nixpkgs.nixlore.dev>
In-Reply-To: <116717.patch.5f84520f7d4c@nixpkgs.nixlore.dev>
References: <116717@nixpkgs.nixlore.dev> <116717.patch.5f84520f7d4c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/116717#discussion_r596834780
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/openjdk/15.nix b/pkgs/development/compilers/openjdk/15.nix
> @@ -0,0 +1,158 @@
> [...]
> +
> +    installPhase = ''
> +      mkdir -p $out/lib
> +
> +      mv build/*/images/jdk $out/lib/openjdk
> +
> +      # Remove some broken manpages.
> +      rm -rf $out/lib/openjdk/man/ja*

```suggestion
      rm -r $out/lib/openjdk/man/ja*
```
just to make sure we remove something. Maybe they move in the future or rename, etc.
