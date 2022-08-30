From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/0] Xray package, mostly a copy of v2ray, but with better UDP support
Date: Tue, 30 Aug 2022 15:17:50 +0000
Message-ID: <187987.rc958619075@nixpkgs.nixlore.dev>
In-Reply-To: <187987@nixpkgs.nixlore.dev>
References: <187987@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/187987#discussion_r958619075
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/networking/xray/default.nix b/pkgs/tools/networking/xray/default.nix
> @@ -0,0 +1,54 @@
> [...]
> +    paths = assets;
> +  };
> +
> +in
> +buildGoModule rec {
> +  pname = "v2ray";
> +  inherit version src;
> +  inherit vendorSha256;

```suggestion
let
  assetsDrv = symlinkJoin {
    name = "v2ray-assets";
    paths = assets;
  };

in
buildGoModule rec {
  pname = "v2ray";
  version = "1.5.5";

  src = fetchFromGitHub {
    owner = "XTLS";
    repo = "Xray-core";
    rev = "v${version}";
    sha256 = "x2aNAu+H3qJIKjQbE0rYxfQAWucvOMaU2eSy9YIZdcQ=";
  };

  vendorSha256 = "sha256-PBcUKUP06QKTu3djxoTb7B7Ld86fZz7+SDewRZy1YmQ=";
```
