From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] isabelle: 2020 -> 2021
Date: Sun, 07 Mar 2021 16:20:13 +0000
Message-ID: <115339.rc589053153@nixpkgs.nixlore.dev>
In-Reply-To: <115339.patch.2e9d9fd5dc77@nixpkgs.nixlore.dev>
References: <115339@nixpkgs.nixlore.dev> <115339.patch.2e9d9fd5dc77@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/115339#discussion_r589053153
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/logic/isabelle/default.nix b/pkgs/applications/science/logic/isabelle/default.nix
> @@ -58,8 +72,21 @@ stdenv.mkDerivation rec {
> [...]
> +
> +    substituteInPlace src/Pure/System/isabelle_system.scala \
> +      --replace 'List("/usr/bin/env", "bash")' 'List("'$SHELL'")'
> +
> +    substituteInPlace lib/Tools/env \
> +      --replace /usr/bin/env ${coreutils}/bin/env
> +
> +    rm -rf lib/classes heaps

```suggestion
    rm -r lib/classes heaps
```
