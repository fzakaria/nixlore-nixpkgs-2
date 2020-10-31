From: "WilliButz" <WilliButz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/prometheus: Support environmentFile
Date: Sat, 31 Oct 2020 15:09:43 +0000
Message-ID: <97933.rc515506309@nixpkgs.nixlore.dev>
In-Reply-To: <97933.patch.5c48b2f1e269@nixpkgs.nixlore.dev>
References: <97933@nixpkgs.nixlore.dev> <97933.patch.5c48b2f1e269@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/97933#discussion_r515506309
X-GitHub-Login: WilliButz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/monitoring/prometheus/default.nix b/nixos/modules/services/monitoring/prometheus/default.nix
> @@ -522,6 +522,45 @@ in {
> [...]
> +
> +        <programlisting>
> +          # Example scrape config entry handling an OAuth bearer token
> +          {
> +            job_name = "home_assistant";
> +            metrics_path = "/api/prometheus";
> +            scheme = "https";
> +            bearer_token = "\${HOME_ASSISTANT_BEARER_TOKEN}";

OfBorg failed because this variable needs to be escaped with two single quotes in a multi-line string:
```suggestion
            bearer_token = "''${HOME_ASSISTANT_BEARER_TOKEN}";
```
(see the part about multi-line strings in https://nixos.org/manual/nix/stable/#idm140737322059824)
