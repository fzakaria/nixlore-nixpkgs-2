From: "zhaofengli" <zhaofengli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] [Backport release-21.05] unifi5: Follow new mitigation guidelines
Date: Sat, 18 Dec 2021 22:52:14 +0000
Message-ID: <151178.rc771873658@nixpkgs.nixlore.dev>
In-Reply-To: <151178.patch.e000da59d455@nixpkgs.nixlore.dev>
References: <151178@nixpkgs.nixlore.dev> <151178.patch.e000da59d455@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/151178#discussion_r771873658
X-GitHub-Login: zhaofengli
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
> +      server.wait_until_succeeds("curl -Lk https://localhost:8443 >&2", timeout=300)

```suggestion
      server.wait_until_succeeds("curl -Lk https://localhost:8443 >&2")
```
