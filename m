From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] materialize: remove designation as broken
Date: Sat, 30 Jul 2022 17:41:51 +0000
Message-ID: <183639.rc933861848@nixpkgs.nixlore.dev>
In-Reply-To: <183639.patch.60cf5957c5a1@nixpkgs.nixlore.dev>
References: <183639@nixpkgs.nixlore.dev> <183639.patch.60cf5957c5a1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/183639#discussion_r933861848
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

```suggestion
  # tests currently fail on aarch64-darwin:
  # ...
```
Please replace ... with why the tests fail.
