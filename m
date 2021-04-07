From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] gobgpd: init at 2.26.0
Date: Wed, 07 Apr 2021 00:27:20 +0000
Message-ID: <111316.rc608261347@nixpkgs.nixlore.dev>
In-Reply-To: <111316.patch.8b11f5b705fd@nixpkgs.nixlore.dev>
References: <111316@nixpkgs.nixlore.dev> <111316.patch.8b11f5b705fd@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/111316#discussion_r608261347
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/gobgpd.nix b/nixos/tests/gobgpd.nix
> @@ -0,0 +1,47 @@
> [...]
> +  name = "gobgpd";
> +
> +  meta = with pkgs.lib.maintainers; {
> +    maintainers = [ higebu ];
> +  };
> +
> +  nodes = {
> +    node = { ... }: {

The test should likely have multiple nodes to establish bgp sessions amongst each other, and check that this works.
