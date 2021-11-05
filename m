From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] marble-marcher: init at unstable-2019-04-22
Date: Fri, 05 Nov 2021 16:33:00 +0000
Message-ID: <144037.rc743812770@nixpkgs.nixlore.dev>
In-Reply-To: <144037.patch.a1d9b04db170@nixpkgs.nixlore.dev>
References: <144037@nixpkgs.nixlore.dev> <144037.patch.a1d9b04db170@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/144037#discussion_r743812770
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/marble-marcher/default.nix b/pkgs/games/marble-marcher/default.nix
> @@ -0,0 +1,67 @@
> [...]
> +    sha256 = "1kpn9wnf14wm7867dp3lhb10065h4vzy101gab18zkphlwl1dbwq";
> +  };
> +  assets = stdenv.mkDerivation {
> +    pname = "${pname}-assets-pack";
> +    inherit version src;
> +    installPhase = ''
> +      mkdir -p -- "$out/assets" || exit
> +      cp -- "$src/assets/"* "$out/assets" || exit

```suggestion
      mkdir -p "$out/assets"
      cp "$src/assets/"* "$out/assets"
```

We control $out and it can't contain -- also if the commands fail nix will stop anyway.
