From: "moni-dz" <moni-dz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bunnyfetch: fix build of bunnyfetch
Date: Wed, 23 Jun 2021 17:49:14 +0000
Message-ID: <127936.rc657332488@nixpkgs.nixlore.dev>
In-Reply-To: <127936.patch.74e4ba987e6b@nixpkgs.nixlore.dev>
References: <127936@nixpkgs.nixlore.dev> <127936.patch.74e4ba987e6b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/127936#discussion_r657332488
X-GitHub-Login: moni-dz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/bunnyfetch/default.nix b/pkgs/tools/misc/bunnyfetch/default.nix
> @@ -1,28 +1,31 @@
> [...]
> -buildGoModule rec {
> -  pname = "bunnyfetch";
> -  version = "unstable-2021-05-24";
> +let buildGoModule116 = buildGoModule.override {
> +  go = buildPackages.go_1_16;
> +};
> +in
> +  buildGoModule rec {

`buildGoModule` already defaults to Go 1.16, so this isnt necessary.
