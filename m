From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] grafana-agent: add Darwin support
Date: Sun, 08 Jan 2023 23:56:49 +0000
Message-ID: <204995.rc1064223512@nixpkgs.nixlore.dev>
In-Reply-To: <204995.patch.209611b2e18e@nixpkgs.nixlore.dev>
References: <204995@nixpkgs.nixlore.dev> <204995.patch.209611b2e18e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/204995#discussion_r1064223512
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/monitoring/grafana-agent/default.nix b/pkgs/servers/monitoring/grafana-agent/default.nix
> @@ -38,7 +38,7 @@ buildGoModule rec {
>  
>    # uses go-systemd, which uses libsystemd headers
>    # https://github.com/coreos/go-systemd/issues/351
> -  NIX_CFLAGS_COMPILE = [ "-I${lib.getDev systemd}/include" ];
> +  NIX_CFLAGS_COMPILE = [] ++ lib.optionals stdenv.isLinux [ "-I${lib.getDev systemd}/include" ];

```suggestion
  NIX_CFLAGS_COMPILE = lib.optionals stdenv.isLinux [ "-I${lib.getDev systemd}/include" ];
```
