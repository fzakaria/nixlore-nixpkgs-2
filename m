From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] roadrunner: init at 2023.2.2
Date: Wed, 16 Aug 2023 00:53:24 +0000
Message-ID: <227144.rc1295272500@nixpkgs.nixlore.dev>
In-Reply-To: <227144.patch.2375c0f072de@nixpkgs.nixlore.dev>
References: <227144@nixpkgs.nixlore.dev> <227144.patch.2375c0f072de@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/227144#discussion_r1295272500
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/roadrunner/default.nix b/pkgs/servers/roadrunner/default.nix
> @@ -0,0 +1,56 @@
> [...]
> +    substituteInPlace internal/rpc/test/config_rpc_ok.yaml \
> +      --replace "127.0.0.1:55555" "127.0.0.1:55554"
> +
> +    substituteInPlace internal/rpc/test/config_rpc_conn_err.yaml \
> +      --replace "127.0.0.1:0" "127.0.0.1:55554"
> +  '';
> +
> +  vendorSha256 = "sha256-pRZaJ1PBtshhna71V86IJ0VKs0u9wCFG27mghcE/8xY";

```suggestion
  vendorHash = "sha256-pRZaJ1PBtshhna71V86IJ0VKs0u9wCFG27mghcE/8xY";
```
