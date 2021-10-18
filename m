From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openjdk17: init at 17.0.1+12
Date: Mon, 18 Oct 2021 19:19:13 +0000
Message-ID: <140257.rc731241915@nixpkgs.nixlore.dev>
In-Reply-To: <140257.patch.64a379be05a8@nixpkgs.nixlore.dev>
References: <140257@nixpkgs.nixlore.dev> <140257.patch.64a379be05a8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/140257#discussion_r731241915
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/openjdk/17.nix b/pkgs/development/compilers/openjdk/17.nix
> @@ -0,0 +1,160 @@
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
