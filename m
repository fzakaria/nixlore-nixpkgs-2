From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openjdk17: init at 17.0.1+12
Date: Mon, 18 Oct 2021 19:18:09 +0000
Message-ID: <140257.rc731241220@nixpkgs.nixlore.dev>
In-Reply-To: <140257.patch.64a379be05a8@nixpkgs.nixlore.dev>
References: <140257@nixpkgs.nixlore.dev> <140257.patch.64a379be05a8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/140257#discussion_r731241220
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/openjdk/17.nix b/pkgs/development/compilers/openjdk/17.nix
> @@ -0,0 +1,160 @@
> [...]
> +    '';
> +
> +    postFixup = ''
> +      # Build the set of output library directories to rpath against
> +      LIBDIRS=""
> +      for output in $outputs; do
> +        if [ "$output" = debug ]; then continue; fi
> +        LIBDIRS="$(find $(eval echo \$$output) -name \*.so\* -exec dirname {} \+ | sort | uniq | tr '\n' ':'):$LIBDIRS"

```suggestion
        LIBDIRS="$(find $(eval echo \$$output) -name \*.so\* -exec dirname {} \+ | sort -u | tr '\n' ':'):$LIBDIRS"
```
