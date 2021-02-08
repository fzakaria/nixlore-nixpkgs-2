From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] promscale: 0.1.4 -> 0.2.0
Date: Mon, 08 Feb 2021 21:40:55 +0000
Message-ID: <112436.rc572393299@nixpkgs.nixlore.dev>
In-Reply-To: <112436.patch.f5f512512e71@nixpkgs.nixlore.dev>
References: <112436@nixpkgs.nixlore.dev> <112436.patch.f5f512512e71@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/112436#discussion_r572393299
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/monitoring/prometheus/promscale.nix b/pkgs/servers/monitoring/prometheus/promscale.nix
> @@ -5,20 +5,29 @@
> [...]
>    doCheck = false; # Requires access to a docker daemon
> +  doInstallCheck = true;
> +  installCheckPhase = ''
> +    if [[ "$("$out/bin/${pname}" -version)" == "${version}" ]]; then
> +      echo '${pname} smoke check passed'
> +    else
> +      echo '${pname} smoke check failed'
> +      return 1

```suggestion
      exit 1
```
