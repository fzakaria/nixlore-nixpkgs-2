From: "LeSuisse" <LeSuisse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] prometheus-shelly-exporter: init at 1.0.0
Date: Mon, 30 Jan 2023 19:28:06 +0000
Message-ID: <213534.rc1091054560@nixpkgs.nixlore.dev>
In-Reply-To: <213534.rc1090946987@nixpkgs.nixlore.dev>
References: <213534@nixpkgs.nixlore.dev> <213534.rc1090946987@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/213534#discussion_r1091054560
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

You need to add your test in `nixos/tests/prometheus-exporters.nix`.

For our purposes I'm guessing something simple would be good enough e.g. a JSON file containing `{}` for the metrics file and checking the endpoint can be accessed could be good enough. We would need to access the Shelly Cloud to do something more precise.
