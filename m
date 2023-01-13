From: "ivankovnatsky" <ivankovnatsky@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] pv-migrate: init at 1.0.1
Date: Fri, 13 Jan 2023 09:43:21 +0000
Message-ID: <210373.rc1069152574@nixpkgs.nixlore.dev>
In-Reply-To: <210373.patch.37b7d4da729e@nixpkgs.nixlore.dev>
References: <210373@nixpkgs.nixlore.dev> <210373.patch.37b7d4da729e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/210373#discussion_r1069152574
X-GitHub-Login: ivankovnatsky
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/cluster/pv-migrate/default.nix b/pkgs/applications/networking/cluster/pv-migrate/default.nix
> @@ -0,0 +1,36 @@
> [...]
> +    "-s"
> +    "-w"
> +    "-X main.version=v${version}"
> +    "-X main.commit=${src.rev}"
> +  ];
> +
> +  preBuild = ''
> +    ldflags+=" -X main.date=$(date +%Y-%m-%d-%T)"

```suggestion
    ldflags+=" -X main.date=1970-01-01-00:00:01"
```
