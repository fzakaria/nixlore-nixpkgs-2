From: "danieldk" <danieldk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] osm-cli: init at 0.1.0
Date: Thu, 06 Aug 2020 07:50:28 +0000
Message-ID: <94748.rc466212284@nixpkgs.nixlore.dev>
In-Reply-To: <94748.patch.922ffe725d21@nixpkgs.nixlore.dev>
References: <94748@nixpkgs.nixlore.dev> <94748.patch.922ffe725d21@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/94748#discussion_r466212284
X-GitHub-Login: danieldk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/cluster/osm/cli/default.nix b/pkgs/applications/networking/cluster/osm/cli/default.nix
> @@ -0,0 +1,33 @@
> [...]
> +  sha256 = "0hc63xvww4p4bqsq2ihz5in5ia9x7ibfa7ixd6fkxvdb1rbwxrx6";
> +  vendorSha256 = "03qy4gl9lii4amsfg2y4ib5xwg74gri601pkfa3c7jwc034xf5kf";
> +in buildGoModule {
> +  name = "osm-cli-${version}";
> +  pname = "osm";
> +  version = version;
> +
> +  vendorSha256 = vendorSha256;

```suggestion
  inherit version vendorSha256;

  pname = "osm";
```

`name` is defined in terms of `pname` and `version` in `stdenv`, so you do not need to define it explicitly.
