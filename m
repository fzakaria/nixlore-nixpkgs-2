From: "LeSuisse" <LeSuisse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] prometheus-shelly-exporter: init at 1.0.0
Date: Mon, 30 Jan 2023 20:22:29 +0000
Message-ID: <213534.rc1091102657@nixpkgs.nixlore.dev>
In-Reply-To: <213534.rc1090946987@nixpkgs.nixlore.dev>
References: <213534@nixpkgs.nixlore.dev> <213534.rc1090946987@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/213534#discussion_r1091102657
X-GitHub-Login: LeSuisse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/monitoring/prometheus/shelly-exporter.nix b/pkgs/servers/monitoring/prometheus/shelly-exporter.nix
> @@ -0,0 +1,24 @@
> [...]
> +    repo = pname;
> +    rev = "v" + version;
> +    sha256 = "sha256-L0TuBDq5eEahQvzqd1WuvmXuQbbblCM+Nvj15IybnVo=";
> +  };
> +
> +  vendorSha256 = "sha256-BCrge2xLT4b4wpYA+zcsH64a/nfV8+HeZF7L49p2gEw=";
> +
> +  passthru.tests = { inherit (nixosTests.prometheus-exporters) shelly_exporter; };

It looks like we can:

```
$ ./result/bin/shelly_exporter -metrics-file=/tmp/test.json
metrics available at http://127.0.0.1:9784/metrics
$ curl http://127.0.0.1:9784/metrics
[...]
$ cat /tmp/test.json
{}
```
