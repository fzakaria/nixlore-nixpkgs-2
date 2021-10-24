From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixos/tests/k3s: add a single-node docker test, tweak the existing test
Date: Sun, 24 Oct 2021 12:44:05 +0000
Message-ID: <142706.rc735113708@nixpkgs.nixlore.dev>
In-Reply-To: <142706.patch.3c61779d5c15@nixpkgs.nixlore.dev>
References: <142706@nixpkgs.nixlore.dev> <142706.patch.3c61779d5c15@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/142706#discussion_r735113708
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/k3s.nix b/nixos/tests/k3s.nix
> @@ -1,78 +1,78 @@
> [...]
> +      maintainers = [ euank ];
> +    };
>  
> -  nodes = {
> -    k3s =
> -      { pkgs, ... }: {
> -        environment.systemPackages = [ pkgs.k3s pkgs.gzip ];
> +    machine = { pkgs, ... }: {

Changing `nodes.machine` -> `machine` makes this harder to make the test multi-machine. Is the intent to have a separate file for the multiple machines test? If so, perhaps rename the file `-single-node`.
