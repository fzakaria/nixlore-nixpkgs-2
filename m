From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] prometheus-node-exporter: fix version info
Date: Sat, 12 Jun 2021 16:20:54 +0000
Message-ID: <126580.rc650409175@nixpkgs.nixlore.dev>
In-Reply-To: <126580.patch.ad5830098f6a@nixpkgs.nixlore.dev>
References: <126580@nixpkgs.nixlore.dev> <126580.patch.ad5830098f6a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/126580#discussion_r650409175
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/monitoring/prometheus/node-exporter.nix b/pkgs/servers/monitoring/prometheus/node-exporter.nix
> @@ -23,8 +23,11 @@ buildGoModule rec {
>      goPackagePath = "github.com/prometheus/node_exporter";
>    in ''
>      -ldflags=
> -        -X ${goPackagePath}/vendor/github.com/prometheus/common/version.Version=${version}
> -        -X ${goPackagePath}/vendor/github.com/prometheus/common/version.Revision=${rev}
> +        -X github.com/prometheus/common/version.Version=${version}

```suggestion
        -s -w
        -X github.com/prometheus/common/version.Version=${version}
```
