From: "delroth" <delroth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] Add rtl_433 Prometheus exporter
Date: Fri, 28 Aug 2020 00:47:22 +0000
Message-ID: <96511.rc478770535@nixpkgs.nixlore.dev>
In-Reply-To: <96511.patch.af28dac3ac66@nixpkgs.nixlore.dev>
References: <96511@nixpkgs.nixlore.dev> <96511.patch.af28dac3ac66@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/96511#discussion_r478770535
X-GitHub-Login: delroth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/monitoring/prometheus/rtl_433-exporter.nix b/pkgs/servers/monitoring/prometheus/rtl_433-exporter.nix
> @@ -0,0 +1,25 @@
> [...]
> +    sha256 = "0yz0jv5h9iwc2s136mph8wf056w4zr9vscpzcj21pnd1q6f7wpwf";
> +  };
> +
> +  postPatch = "substituteInPlace rtl_433_prometheus.go --replace /bin/bash ${pkgs.bash}/bin/bash";
> +
> +  vendorSha256 = "03mnmzq72844hzyw7iq5g4gm1ihpqkg4i9dgj2yln1ghwk843hq6";
> +
> +  doCheck = false;

Could you add a comment explaining why the tests are disabled? (or enable them)
