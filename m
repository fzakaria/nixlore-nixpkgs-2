From: "superherointj" <superherointj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/k3s: streamline HA setup
Date: Mon, 29 Aug 2022 14:40:36 +0000
Message-ID: <185231.rc957430252@nixpkgs.nixlore.dev>
In-Reply-To: <185231.patch.60e0d3d73670@nixpkgs.nixlore.dev>
References: <185231@nixpkgs.nixlore.dev> <185231.patch.60e0d3d73670@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/185231#discussion_r957430252
X-GitHub-Login: superherointj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/k3s/multi-node.nix b/nixos/tests/k3s/multi-node.nix
> @@ -65,14 +65,38 @@ import ../make-test-python.nix ({ pkgs, ... }:
> [...]
> +        virtualisation.memorySize = 1536;
> +        virtualisation.diskSize = 4096;
> +
> +        services.k3s = {
> +          inherit tokenFile;
> +          enable = true;
> +          role = "server";
> +          package = pkgs.k3s;

```suggestion
```
Already default values.
