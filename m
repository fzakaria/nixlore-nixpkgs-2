From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] netease-cloud-music-gtk: init at 1.2.2
Date: Wed, 10 Nov 2021 10:21:43 +0000
Message-ID: <145320.rc746448331@nixpkgs.nixlore.dev>
In-Reply-To: <145320.patch.7148439d8965@nixpkgs.nixlore.dev>
References: <145320@nixpkgs.nixlore.dev> <145320.patch.7148439d8965@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/145320#discussion_r746448331
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/netease-cloud-music-gtk/default.nix b/pkgs/applications/audio/netease-cloud-music-gtk/default.nix
> @@ -0,0 +1,61 @@
> [...]
> +  version = "1.2.2";
> +  src = fetchFromGitHub {
> +    owner = "gmg137";
> +    repo = "netease-cloud-music-gtk";
> +    rev = version;
> +    sha256 = "sha256-42MaylfG5LY+TiYHWQMoh9CiVLShKXSBpMrxdWhujow=";
> +  };
> +  cargoSha256 = "sha256-A9wIcESdaJwLY4g/QlOxMU5PBB9wjvIzaXBSqeiRJBM=";

```suggestion
}:

rustPlatform.buildRustPackage rec {
  pname = "netease-cloud-music-gtk";
  version = "1.2.2";

  src = fetchFromGitHub {
    owner = "gmg137";
    repo = "netease-cloud-music-gtk";
    rev = version;
    sha256 = "sha256-42MaylfG5LY+TiYHWQMoh9CiVLShKXSBpMrxdWhujow=";
  };

  cargoSha256 = "sha256-A9wIcESdaJwLY4g/QlOxMU5PBB9wjvIzaXBSqeiRJBM=";
```
