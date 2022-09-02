From: "azahi" <azahi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/services.prometheus.exporters.ipmi: new module along with underlying ipmi_exporter package
Date: Fri, 02 Sep 2022 19:56:03 +0000
Message-ID: <188754.rc961967858@nixpkgs.nixlore.dev>
In-Reply-To: <188754.patch.ca1690c2edff@nixpkgs.nixlore.dev>
References: <188754@nixpkgs.nixlore.dev> <188754.patch.ca1690c2edff@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/188754#discussion_r961967858
X-GitHub-Login: azahi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/monitoring/prometheus/ipmi-exporter.nix b/pkgs/servers/monitoring/prometheus/ipmi-exporter.nix
> @@ -0,0 +1,41 @@
> [...]
> +
> +  passthru.tests = { inherit (nixosTests.prometheus-exporters) ipmi; };
> +
> +  ldflags = [
> +    "-s"
> +    "-w"
> +    "-X github.com/prometheus/common/version.Version=${version}"
> +    "-X github.com/prometheus/common/version.Revision=${rev}"

I think it would be better to have something that resembles a git rev here.
```suggestion
    "-X github.com/prometheus/common/version.Revision=0000000"
```
