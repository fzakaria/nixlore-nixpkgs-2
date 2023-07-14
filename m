From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] bitw: init at unstable-2023-04-08
Date: Fri, 14 Jul 2023 22:41:53 +0000
Message-ID: <243544.rc1264223997@nixpkgs.nixlore.dev>
In-Reply-To: <243544.patch.96501ff13977@nixpkgs.nixlore.dev>
References: <243544@nixpkgs.nixlore.dev> <243544.patch.96501ff13977@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/243544#discussion_r1264223997
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/security/bitw/default.nix b/pkgs/tools/security/bitw/default.nix
> @@ -0,0 +1,24 @@
> [...]
> +  doCheck = false;
> +
> +  src = fetchFromGitHub {
> +    owner = "mvdan";
> +    repo = "bitw";
> +    rev = "b6162395999b253c7ddff7d3a40b380a4a373ec7";
> +    sha256 = "0fglyw5gidybzyjlqi255yqrgdx1dp1a4jb5in4gfa9p87gd6nvm";
> +  };

```suggestion
{ fetchFromGitHub, buildGoModule, lib }:

buildGoModule rec {
  pname = "bitw";
  version = "unstable-2023-04-08";

  src = fetchFromGitHub {
    owner = "mvdan";
    repo = "bitw";
    rev = "b6162395999b253c7ddff7d3a40b380a4a373ec7";
    sha256 = "0fglyw5gidybzyjlqi255yqrgdx1dp1a4jb5in4gfa9p87gd6nvm";
  };

  vendorHash = "sha256-L6kHDZt0+QMC9BCBgh0CMyfD1lCb8ymq1sl4QqoCGH0=";

  # Requires connection to bitwarden.com.
  doCheck = false;
```
