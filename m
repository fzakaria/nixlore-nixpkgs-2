From: "samuela" <samuela@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] Add NVIDIA DCGM and DCGM-exporter (prometheus)
Date: Tue, 18 Jul 2023 01:31:49 +0000
Message-ID: <235024.rc1266074524@nixpkgs.nixlore.dev>
In-Reply-To: <235024.patch.b25101f15901@nixpkgs.nixlore.dev>
References: <235024@nixpkgs.nixlore.dev> <235024.patch.b25101f15901@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/235024#discussion_r1266074524
X-GitHub-Login: samuela
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/monitoring/prometheus/dcgm-exporter/default.nix b/pkgs/servers/monitoring/prometheus/dcgm-exporter/default.nix
> @@ -0,0 +1,67 @@
> [...]
> +buildGoModule rec {
> +  pname = "dcgm-exporter";
> +  version = "3.1.8-3.1.5";
> +
> +  src = fetchFromGitHub {
> +    owner = "NVIDIA";
> +    repo = "dcgm-exporter";
> +    rev = version;

```suggestion
    rev = "refs/tags/${version}";
```
being more explicit is preferred when specifying revs
