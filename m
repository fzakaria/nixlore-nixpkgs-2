From: "bobby285271" <bobby285271@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] prometheus-gitlab-ci-pipelines-exporter: 0.4.9 -> 0.5.3
Date: Mon, 07 Mar 2022 15:05:49 +0000
Message-ID: <163133.rc820794583@nixpkgs.nixlore.dev>
In-Reply-To: <163133.patch.699876830ece@nixpkgs.nixlore.dev>
References: <163133@nixpkgs.nixlore.dev> <163133.patch.699876830ece@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/163133#discussion_r820794583
X-GitHub-Login: bobby285271
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/monitoring/prometheus/gitlab-ci-pipelines-exporter.nix b/pkgs/servers/monitoring/prometheus/gitlab-ci-pipelines-exporter.nix
> @@ -2,23 +2,29 @@
> [...]
> +  vendorSha256 = "UszZaxql5sO4DSDVD/UIjeeDojCQEPF+ATL7O9MaTG8=";
>    doCheck = true;
>  
>    meta = with lib; {
>      description = "Prometheus / OpenMetrics exporter for GitLab CI pipelines insights";
>      homepage = "https://github.com/mvisonneau/gitlab-ci-pipelines-exporter";
>      license = licenses.asl20;
> +    platforms = platforms.unix ++ platforms.darwin;

For `buildGoModule`, this should only be set if the package doesn't work with the default platforms (`platforms.linux ++ platforms.darwin`).

https://github.com/NixOS/nixpkgs/blob/ebaf33dd1ff8fc67b59629788f74d94b82db5442/pkgs/development/go-modules/generic/default.nix#L264-L267

```suggestion
```
