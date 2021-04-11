From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixos/trafficserver: init
Date: Sun, 11 Apr 2021 20:50:36 +0000
Message-ID: <119172.rc611244412@nixpkgs.nixlore.dev>
In-Reply-To: <119172.patch.da69e884b8d1@nixpkgs.nixlore.dev>
References: <119172@nixpkgs.nixlore.dev> <119172.patch.da69e884b8d1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/119172#discussion_r611244412
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/http/trafficserver/default.nix b/pkgs/servers/http/trafficserver/default.nix
> @@ -0,0 +1,185 @@
> [...]
> +      src/traffic_via/test_traffic_via \
> +      src/traffic_logstats/tests \
> +      tools/check-unused-dependencies
> +
> +    substituteInPlace configure --replace '/usr/bin/file' '${file}/bin/file'
> +  '' + lib.optionalString stdenv.isLinux ''
> +    substituteInPlace configure --replace \
> +      '/usr/include/linux' '${linuxHeaders}/include/linux'

```suggestion
    substituteInPlace configure \
      --replace '/usr/include/linux' '${linuxHeaders}/include/linux'
```
