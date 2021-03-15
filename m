From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] grafana-loki: don't build test executables
Date: Mon, 15 Mar 2021 18:24:52 +0000
Message-ID: <116451.rc594582713@nixpkgs.nixlore.dev>
In-Reply-To: <116451.patch.4fe666a3d79c@nixpkgs.nixlore.dev>
References: <116451@nixpkgs.nixlore.dev> <116451.patch.4fe666a3d79c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/116451#discussion_r594582713
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/monitoring/loki/default.nix b/pkgs/servers/monitoring/loki/default.nix
> @@ -14,7 +14,12 @@ buildGoModule rec {
> [...]
>    vendorSha256 = null;
>  
> -  subPackages = [ "..." ];
> +  subPackages = [
> +    "cmd/loki"
> +    "cmd/loki-canary"
> +    "cmd/promtail"
> +    "cmd/logcli"

While at it, can we split promtail, loki and logcli into different packages? I don't need promtail and logcli on every machine reporting logs, its a 1:n relationship for most deployments. And logcli is also useful on machines not running loki themselves, but querying them.
