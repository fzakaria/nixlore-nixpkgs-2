From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] grafana-agent: add Darwin support
Date: Sun, 08 Jan 2023 23:57:10 +0000
Message-ID: <204995.rc1064223572@nixpkgs.nixlore.dev>
In-Reply-To: <204995.patch.209611b2e18e@nixpkgs.nixlore.dev>
References: <204995@nixpkgs.nixlore.dev> <204995.patch.209611b2e18e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/204995#discussion_r1064223572
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/monitoring/grafana-agent/default.nix b/pkgs/servers/monitoring/grafana-agent/default.nix
> @@ -48,7 +48,7 @@ buildGoModule rec {
>    # go-systemd uses libsystemd under the hood, which does dlopen(libsystemd) at
>    # runtime.
>    # Add to RUNPATH so it can be found.
> -  postFixup = ''
> +  postFixup = lib.optionals stdenv.isLinux ''

```suggestion
  postFixup = lib.optionalString stdenv.isLinux ''
```
