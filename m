From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] collectd: validate config at build time
Date: Wed, 22 Dec 2021 15:40:47 +0000
Message-ID: <151765.rc773983331@nixpkgs.nixlore.dev>
In-Reply-To: <151765.patch.2efc1fde0a87@nixpkgs.nixlore.dev>
References: <151765@nixpkgs.nixlore.dev> <151765.patch.2efc1fde0a87@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/151765#discussion_r773983331
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/collectd.nix b/nixos/tests/collectd.nix
> @@ -0,0 +1,33 @@
> [...]
> +      };
> +      environment.systemPackages = [ pkgs.rrdtool ];
> +    };
> +
> +  testScript = ''
> +    machine.wait_for_unit("collectd.service")
> +    hostname = machine.succeed("hostname").strip()
> +    file=f"/var/lib/collectd/rrd/{hostname}/load/load.rrd"

Nit: missing whitespace around `=`in `file=...`.
