From: "timstott" <timstott@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tanka: init at v0.11.1
Date: Wed, 05 Aug 2020 14:36:43 +0000
Message-ID: <94659.rc465774471@nixpkgs.nixlore.dev>
In-Reply-To: <94659.rc465362893@nixpkgs.nixlore.dev>
References: <94659@nixpkgs.nixlore.dev> <94659.rc465362893@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/94659#discussion_r465774471
X-GitHub-Login: timstott
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/cluster/tanka/default.nix b/pkgs/applications/networking/cluster/tanka/default.nix
> @@ -0,0 +1,23 @@
> [...]
> +    owner = "grafana";
> +    repo = pname;
> +    rev = "v${version}";
> +    sha256 = "0hp10qgalglsdhh6z6v4azh2hsr89mdrv1g5lssfl5jyink409yd";
> +  };
> +
> +  vendorSha256 = "15x8fqz2d2793ivgxpd9jyr34njzi1xpyxdlfyj1b01n2vr3xg4m";
> +

Looking at the tanka's [Makefile](https://github.com/grafana/tanka/blob/e5556f1c851bcfe2f0ec885896642d7c418c692f/Makefile#L17), the `buildFlagsArray` should be closer to `-ldflags=-s -w -X main.Version=${version}'`
