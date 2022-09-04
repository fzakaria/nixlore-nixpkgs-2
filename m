From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Dolibarr
Date: Sun, 04 Sep 2022 16:29:00 +0000
Message-ID: <185258.rc962339565@nixpkgs.nixlore.dev>
In-Reply-To: <185258.patch.d3a8f120f509@nixpkgs.nixlore.dev>
References: <185258@nixpkgs.nixlore.dev> <185258.patch.d3a8f120f509@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/185258#discussion_r962339565
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/dolibarr.nix b/nixos/tests/dolibarr.nix
> @@ -0,0 +1,113 @@
> [...]
> +      password=${dbPassword}
> +    '';
> +  in ''
> +    start_all()
> +
> +    machine.wait_for_unit("multi-user.target")
> +    machine.wait_for_unit("nginx.service")
> +    machine.wait_for_unit("mysql.service")

```suggestion
```

This shouldn't be necessary if dolibarr sets its systemd options correct and we miss a testing potential here.
