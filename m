From: "timokau" <timokau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] spigot: init at 20200101
Date: Tue, 14 Jul 2020 21:05:18 +0000
Message-ID: <90061.rc454644737@nixpkgs.nixlore.dev>
In-Reply-To: <90061.patch.a15778c1e0e7@nixpkgs.nixlore.dev>
References: <90061@nixpkgs.nixlore.dev> <90061.patch.a15778c1e0e7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/90061#discussion_r454644737
X-GitHub-Login: timokau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/spigot/default.nix b/pkgs/tools/misc/spigot/default.nix
> @@ -0,0 +1,35 @@
> [...]
> +, fetchurl
> +, gmp
> +}:
> +
> +stdenv.mkDerivation rec {
> +  name = "spigot-20200101";
> +  src = fetchurl {
> +    url = "https://www.chiark.greenend.org.uk/~sgtatham/spigot/${name}.b1b0b20.tar.gz";

```suggestion
    url = "https://www.chiark.greenend.org.uk/~sgtatham/spigot/spigot-${version}.b1b0b20.tar.gz";
```

The "b1b0b20" makes me think that this link will probably not remain stable between versions though. Maybe we should use `fetchgit` and fetch from their git repository instead. This will enable automatic updates.
