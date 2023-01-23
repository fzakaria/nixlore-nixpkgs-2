From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] pv-migrate: init at 1.0.1
Date: Mon, 23 Jan 2023 22:36:47 +0000
Message-ID: <210373.rc1084642055@nixpkgs.nixlore.dev>
In-Reply-To: <210373.patch.37b7d4da729e@nixpkgs.nixlore.dev>
References: <210373@nixpkgs.nixlore.dev> <210373.patch.37b7d4da729e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/210373#discussion_r1084642055
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/cluster/pv-migrate/default.nix b/pkgs/applications/networking/cluster/pv-migrate/default.nix
> @@ -0,0 +1,36 @@
> [...]
> +    "-w"
> +    "-X main.version=v${version}"
> +    "-X main.commit=${src.rev}"
> +  ];
> +
> +  preBuild = ''
> +    ldflags+=" -X main.date=1970-01-01-00:00:01"
> +  '';

```suggestion
    "-X main.date=1970-01-01-00:00:01"
  ];
```
that should work ,right?
