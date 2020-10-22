From: "WilliButz" <WilliButz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] Add rtl_433 Prometheus exporter
Date: Thu, 22 Oct 2020 10:21:01 +0000
Message-ID: <96511.rc510048392@nixpkgs.nixlore.dev>
In-Reply-To: <96511.patch.af28dac3ac66@nixpkgs.nixlore.dev>
References: <96511@nixpkgs.nixlore.dev> <96511.patch.af28dac3ac66@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/96511#discussion_r510048392
X-GitHub-Login: WilliButz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/monitoring/prometheus/rtl_433-exporter.nix b/pkgs/servers/monitoring/prometheus/rtl_433-exporter.nix
> @@ -0,0 +1,24 @@
> [...]
> +    rev = "v${version}";
> +    sha256 = "1998gvfa5310bxhi6kfv8bn99369dxph3pwrpp335997b25lc2w2";
> +  };
> +
> +  postPatch = "substituteInPlace rtl_433_prometheus.go --replace /bin/bash ${pkgs.bash}/bin/bash";
> +
> +  vendorSha256 = "03mnmzq72844hzyw7iq5g4gm1ihpqkg4i9dgj2yln1ghwk843hq6";
> +

```suggestion

passthru.tests = { inherit (nixosTests.prometheus-exporters) rtl_433; };

```
