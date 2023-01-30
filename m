From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] prometheus-shelly-exporter: init at 1.0.0
Date: Mon, 30 Jan 2023 19:52:53 +0000
Message-ID: <213534.rc1091076938@nixpkgs.nixlore.dev>
In-Reply-To: <213534.rc1090946987@nixpkgs.nixlore.dev>
References: <213534@nixpkgs.nixlore.dev> <213534.rc1090946987@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/213534#discussion_r1091076938
X-GitHub-Login: drupol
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

It's not possible to run the `shell_exporter` without a valid JSON file... so it's impossible to do a valid test.

What should we do then?
