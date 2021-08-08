From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] grafana-loki: 2.2.1 -> 2.3.0
Date: Sun, 08 Aug 2021 03:01:36 +0000
Message-ID: <133011.rc684705723@nixpkgs.nixlore.dev>
In-Reply-To: <133011.patch.f32bf28db2cc@nixpkgs.nixlore.dev>
References: <133011@nixpkgs.nixlore.dev> <133011.patch.f32bf28db2cc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/133011#discussion_r684705723
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/monitoring/loki/default.nix b/pkgs/servers/monitoring/loki/default.nix
> @@ -38,16 +38,27 @@ buildGoModule rec {
> [...]
> +      "${t}.BuildUser=nix@nixpkgs"
> +      "-X"
> +      "${t}.BuildDate=unknown"
> +      "-X"
> +      "${t}.Branch=unknown"
> +      "-X"
> +      "${t}.Revision=unknown"
> +    ];

```suggestion
  ldflags = let t = "github.com/grafana/loki/pkg/util/build"; in [
    "-s"
    "-w"
    "-X ${t}.Version=${version}"
    "-X ${t}.BuildUser=nix@nixpkgs"
    "-X ${t}.BuildDate=unknown"
    "-X ${t}.Branch=unknown"
    "-X ${t}.Revision=unknown"
  ];
```
