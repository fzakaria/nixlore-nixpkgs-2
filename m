From: "yu-re-ka" <yu-re-ka@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] add grafanaPlugins.grafana-clickhouse-datasource
Date: Mon, 12 Jun 2023 20:43:30 +0000
Message-ID: <234347.rc1227221551@nixpkgs.nixlore.dev>
In-Reply-To: <234347.patch.d70db883e55c@nixpkgs.nixlore.dev>
References: <234347@nixpkgs.nixlore.dev> <234347.patch.d70db883e55c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/234347#discussion_r1227221551
X-GitHub-Login: yu-re-ka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/monitoring/grafana/plugins/grafana-plugin.nix b/pkgs/servers/monitoring/grafana/plugins/grafana-plugin.nix
> @@ -1,14 +1,19 @@
> [...]
> -    url = "https://grafana.com/api/plugins/${pname}/versions/${version}/download";
> -    hash = zipHash;
> -  };
> +  src = (fetchurl {
> +    name = "${pname}-${version}-${plat}.zip";
> +    hash = if lib.isAttrs zipHash then zipHash.${plat} or throw "unsupported system" else zipHash;
> +    url = "https://grafana.com/api/plugins/${pname}/versions/${version}/download" +
> +      (if plat == "x86_64-linux" then "?os=linux&arch=amd64"

I would use an attrset lookup with a throw fallback here as well:

```nix
{
  x86_64-linux = "?os=linux&arch=amd64";
  aarch64-linux = "?os=linux&arch=arm64";
  x86_64-darwin = "?os=darwin&arch=amd64";
  aarch64-darwin = "?os=darwin&arch=arm64";
}.${plat} or throw "unknown system"
```
