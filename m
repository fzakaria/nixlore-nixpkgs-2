From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] opensearch: init at 2.5.0
Date: Wed, 08 Feb 2023 19:17:43 +0000
Message-ID: <175000.rc1100575234@nixpkgs.nixlore.dev>
In-Reply-To: <175000.patch.9e9007e45fec@nixpkgs.nixlore.dev>
References: <175000@nixpkgs.nixlore.dev> <175000.patch.9e9007e45fec@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/175000#discussion_r1100575234
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/opensearch.nix b/nixos/tests/opensearch.nix
> @@ -0,0 +1,19 @@
> [...]
> +        machine.start()
> +        machine.wait_for_unit("opensearch.service")
> +        machine.wait_for_open_port(9200)
> +
> +        machine.succeed(
> +            "curl --fail localhost:9200"
> +        )
> +      '';

```suggestion
    machine.start()
    machine.wait_for_unit("opensearch.service")
    machine.wait_for_open_port(9200)

    machine.succeed(
        "curl --fail localhost:9200"
    )
  '';
```
