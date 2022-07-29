From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] materialize: remove designation as broken
Date: Fri, 29 Jul 2022 20:15:59 +0000
Message-ID: <183639.rc933589038@nixpkgs.nixlore.dev>
In-Reply-To: <183639.patch.60cf5957c5a1@nixpkgs.nixlore.dev>
References: <183639@nixpkgs.nixlore.dev> <183639.patch.60cf5957c5a1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/183639#discussion_r933589038
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/sql/materialize/default.nix b/pkgs/servers/sql/materialize/default.nix
> @@ -87,11 +87,14 @@ rustPlatform.buildRustPackage rec {
>      install --mode=444 -D ./misc/dist/materialized.service $out/etc/systemd/system/materialized.service
>    '';
>  
> +  # The check phase currently fails on aarch64-darwin. This disables
> +  # checks for that architecture but leaves them in place for all others.
> +  doCheck = !(builtins.currentSystem == "aarch64-darwin");

```suggestion
  doCheck = !(stdenv.hostPlatform.system == "aarch64-darwin");
```

IIRC builtins.currentSystem is undefined in flakes
