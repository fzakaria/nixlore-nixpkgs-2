From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/tests/nginx-modsecurity: init
Date: Tue, 22 Feb 2022 21:13:45 +0000
Message-ID: <160042.rc812362574@nixpkgs.nixlore.dev>
In-Reply-To: <160042.patch.21f5ce0bd9a1@nixpkgs.nixlore.dev>
References: <160042@nixpkgs.nixlore.dev> <160042.patch.21f5ce0bd9a1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/160042#discussion_r812362574
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/nginx-modsecurity.nix b/nixos/tests/nginx-modsecurity.nix
> @@ -0,0 +1,39 @@
> [...]
> +        '';
> +      };
> +    };
> +  };
> +  testScript = ''
> +    machine.wait_for_unit("nginx")
> +
> +    response = machine.succeed("curl -fvvv -s http://127.0.0.1/")

This is going to be racy.

```suggestion
    response = machine.wait_until_succeeds("curl -fvvv -s http://127.0.0.1/")
```
