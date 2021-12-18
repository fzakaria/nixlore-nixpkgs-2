From: "pennae" <pennae@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] [Backport release-21.11] unifi5: Follow new mitigation guidelines
Date: Sat, 18 Dec 2021 12:48:13 +0000
Message-ID: <151179.rc771821847@nixpkgs.nixlore.dev>
In-Reply-To: <151179.patch.dd8838a474e3@nixpkgs.nixlore.dev>
References: <151179@nixpkgs.nixlore.dev> <151179.patch.dd8838a474e3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/151179#discussion_r771821847
X-GitHub-Login: pennae
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/unifi.nix b/nixos/tests/unifi.nix
> @@ -0,0 +1,35 @@
> [...]
> +      maintainers = [ zhaofengli ];
> +    };
> +
> +    nodes.server = {
> +      services.unifi = {
> +        enable = true;
> +        unifiPackage = unifi;
> +        openFirewall = false;

this breaks the test (and isn't necessary in 21.11)
```suggestion
```
