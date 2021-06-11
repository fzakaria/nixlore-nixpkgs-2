From: "cpcloud" <cpcloud@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] grafana: 8.0.0 -> 8.0.1
Date: Fri, 11 Jun 2021 13:51:48 +0000
Message-ID: <126577.rc649995416@nixpkgs.nixlore.dev>
In-Reply-To: <126577.patch.df6d55ce69b3@nixpkgs.nixlore.dev>
References: <126577@nixpkgs.nixlore.dev> <126577.patch.df6d55ce69b3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/126577#discussion_r649995416
X-GitHub-Login: cpcloud
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/monitoring/grafana/default.nix b/pkgs/servers/monitoring/grafana/default.nix
> @@ -38,6 +38,10 @@ buildGoModule rec {
>      rm -r scripts/go
>    '';
>  
> +  buildFlagsArray = ''
> +    -ldflags=-s -w -X main.version=${version}

Was the version simply not reported before this change?
