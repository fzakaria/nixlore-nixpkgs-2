From: "pennae" <pennae@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] unifi5: Follow new mitigation guidelines
Date: Sat, 18 Dec 2021 07:46:19 +0000
Message-ID: <151145.rc771796574@nixpkgs.nixlore.dev>
In-Reply-To: <151145.patch.8bbae8e55873@nixpkgs.nixlore.dev>
References: <151145@nixpkgs.nixlore.dev> <151145.patch.8bbae8e55873@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/151145#discussion_r771796574
X-GitHub-Login: pennae
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/unifi.nix b/nixos/tests/unifi.nix
> @@ -0,0 +1,35 @@
> [...]
> +        unifiPackage = unifi;
> +        openFirewall = false;
> +      };
> +    };
> +
> +    testScript = ''
> +      server.wait_for_unit("unifi.service")
> +      server.wait_until_succeeds("curl -Lk https://localhost:8443 >&2", timeout=30)

```suggestion
      server.wait_until_succeeds("curl -Lk https://localhost:8443 >&2", timeout=300)
```
