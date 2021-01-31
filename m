From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/prometheus-exporters/artifactory: init at 1.9.0
Date: Sun, 31 Jan 2021 03:38:39 +0000
Message-ID: <111364.rc567359380@nixpkgs.nixlore.dev>
In-Reply-To: <111364.patch.458fafa8fc9c@nixpkgs.nixlore.dev>
References: <111364@nixpkgs.nixlore.dev> <111364.patch.458fafa8fc9c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/111364#discussion_r567359380
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/monitoring/prometheus/artifactory-exporter.nix b/pkgs/servers/monitoring/prometheus/artifactory-exporter.nix
> @@ -0,0 +1,35 @@
> [...]
> +
> +  vendorSha256 = "18piysgiw62qhbv4zlr4lyl872h7xmpz2cxskchvfh73rpcz9izj";
> +
> +  subPackages = [ "." ];
> +
> +  buildFlagsArray = ''
> +     -ldflags=
> +      -X github.com/prometheus/common/version.Version=${version}

```suggestion
     -ldflags=
      -s -w
      -X github.com/prometheus/common/version.Version=${version}
```
