From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] osm-cli: init at 0.1.0
Date: Thu, 26 Nov 2020 18:42:45 +0000
Message-ID: <94748.rc531186413@nixpkgs.nixlore.dev>
In-Reply-To: <94748.patch.922ffe725d21@nixpkgs.nixlore.dev>
References: <94748@nixpkgs.nixlore.dev> <94748.patch.922ffe725d21@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/94748#discussion_r531186413
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/cluster/osm/cli/default.nix b/pkgs/applications/networking/cluster/osm/cli/default.nix
> @@ -0,0 +1,31 @@
> [...]
> +
> +  src = fetchFromGitHub {
> +    inherit sha256;
> +
> +    owner = "openservicemesh";
> +    repo = "osm";
> +    rev = "v${version}";
> +  };

```suggestion
buildGoModule rec {
  pname = "osm-cli";
  version = "0.1.0";

  src = fetchFromGitHub {
    owner = "openservicemesh";
    repo = "osm";
    rev = "v${version}";
    sha256 = "0hc63xvww4p4bqsq2ihz5in5ia9x7ibfa7ixd6fkxvdb1rbwxrx6";
  };

  vendorSha256 = "03qy4gl9lii4amsfg2y4ib5xwg74gri601pkfa3c7jwc034xf5kf";
```
