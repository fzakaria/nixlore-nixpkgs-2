From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] syncthing_exporter: init at 0.3.0
Date: Sat, 15 May 2021 08:58:51 +0000
Message-ID: <123070.rc632918821@nixpkgs.nixlore.dev>
In-Reply-To: <123070.patch.c9502643c94b@nixpkgs.nixlore.dev>
References: <123070@nixpkgs.nixlore.dev> <123070.patch.c9502643c94b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/123070#discussion_r632918821
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/syncthing_exporter/default.nix b/pkgs/applications/misc/syncthing_exporter/default.nix
> @@ -0,0 +1,26 @@
> [...]
> +  vendorSha256 = "sha256-JbrCgt5Tu65IZNqtz3OvIESwYO1p6cH1ohzkVc1pwTE=";
> +
> +  postInstallCheck = ''
> +    $out/bin/syncthing_exporter --version > /dev/null
> +  '';
> +
> +  meta = with lib; {
> +    description = "Syncthing metrics exporter for prometheus";

[Prometheus](https://prometheus.io/) is using `Prometheus` not `prometheus`. We should respect their way of using the name.

```suggestion
    description = "Syncthing metrics exporter for Prometheus";
```
