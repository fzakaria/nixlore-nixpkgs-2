From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] prometheus-knot-exporter: init at 2021-01-30; minor module improvements
Date: Fri, 05 Mar 2021 15:24:11 +0000
Message-ID: <115185.rc588380235@nixpkgs.nixlore.dev>
In-Reply-To: <115185.patch.c62eef5675e6@nixpkgs.nixlore.dev>
References: <115185@nixpkgs.nixlore.dev> <115185.patch.c62eef5675e6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/115185#discussion_r588380235
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/monitoring/prometheus/knot-exporter.nix b/pkgs/servers/monitoring/prometheus/knot-exporter.nix
> @@ -0,0 +1,37 @@
> [...]
> +  buildInputs = [ python3 ];
> +
> +  installPhase = ''
> +    runHook preInstall
> +
> +    install -Dm0755 knot_exporter $out/bin/knot_exporter
> +    patchShebangs $out/bin
> +    buildPythonPath ${python3.pkgs.prometheus_client}

Something for another PR: prometheus_client should be renamed to prometheus-client.
