From: "symphorien" <symphorien@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/davical: init
Date: Sun, 15 Aug 2021 18:54:40 +0000
Message-ID: <121406.rc689129032@nixpkgs.nixlore.dev>
In-Reply-To: <121406.patch.9ffafff0d527@nixpkgs.nixlore.dev>
References: <121406@nixpkgs.nixlore.dev> <121406.patch.9ffafff0d527@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/121406#discussion_r689129032
X-GitHub-Login: symphorien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/davical.nix b/nixos/tests/davical.nix
> @@ -0,0 +1,26 @@
> [...]
> +  testScript = ''
> +    start_all()
> +
> +    machine.wait_for_unit("postgresql.service")
> +    machine.wait_for_unit("phpfpm-davical.service")
> +    machine.wait_for_unit("httpd.service")
> +
> +    page = machine.succeed("curl -L http://localhost/")

```suggestion
    page = machine.succeed("curl --fail -L http://localhost/")
```
