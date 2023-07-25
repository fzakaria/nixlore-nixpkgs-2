From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/fanout: init fanout oneshot module
Date: Tue, 25 Jul 2023 00:57:53 +0000
Message-ID: <245246.rc1272889930@nixpkgs.nixlore.dev>
In-Reply-To: <245246.patch.9c0cb4e5140b@nixpkgs.nixlore.dev>
References: <245246@nixpkgs.nixlore.dev> <245246.patch.9c0cb4e5140b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/245246#discussion_r1272889930
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/fanout.nix b/nixos/tests/fanout.nix
> @@ -0,0 +1,32 @@
> [...]
> +, config ? {}
> +, pkgs ? import ../.. { inherit system config; }
> +}:
> +import ./make-test-python.nix {
> +  name = "fanout";
> +  meta = with pkgs.lib.maintainers; {
> +    maintainers = [ therishidesai ];
> +  };

```suggestion
  meta.maintainers = [ lib.maintainers.therishidesai ];
```
