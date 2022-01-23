From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] tile38: init at 1.27.1
Date: Sun, 23 Jan 2022 05:07:08 +0000
Message-ID: <155907.rc790221680@nixpkgs.nixlore.dev>
In-Reply-To: <155907.patch.e1317cb5a170@nixpkgs.nixlore.dev>
References: <155907@nixpkgs.nixlore.dev> <155907.patch.e1317cb5a170@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/155907#discussion_r790221680
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/tile38/default.nix b/pkgs/servers/tile38/default.nix
> @@ -0,0 +1,30 @@
> [...]
> +    sha256 = "sha256-CT611ZQmUYb6AclDEWXQsKDNxpwdJ+jqxIdDKGRo4/Q=";
> +  };
> +
> +  vendorSha256 = "sha256-FeQbfnvdERg5jtiTaT7Uz1YvmYLDXCDEf4sAyr3+Avk=";
> +
> +  subPackages = [ "cmd/tile38-cli" "cmd/tile38-server" ];
> +
> +  ldflags = [ "-X github.com/tidwall/tile38/core.Version=${version}" ];

```suggestion
  ldflags = [ "-X github.com/tidwall/tile38/core.Version=${version}" "-s" "-w" ];
```
