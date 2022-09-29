From: "cole-h" <cole-h@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/please: init module
Date: Thu, 29 Sep 2022 21:04:10 +0000
Message-ID: <192671.rc984021422@nixpkgs.nixlore.dev>
In-Reply-To: <192671.patch.159d64a73ab5@nixpkgs.nixlore.dev>
References: <192671@nixpkgs.nixlore.dev> <192671.patch.159d64a73ab5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/192671#discussion_r984021422
X-GitHub-Login: cole-h
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/security/please.nix b/nixos/modules/security/please.nix
> @@ -0,0 +1,84 @@
> [...]
> +      in
> +      {
> +        please = {
> +          source = "${cfg.package.out}/bin/please";
> +          inherit owner group setuid;
> +        };
> +        pleaseedit = {
> +          source = "${cfg.package.out}/bin/pleaseedit";

Nit:

These shouldn't need to refer to the `out` output by name, since it appears there is only 1 output at the moment. If you want to be "more correct" in case the binaries get moved to the `bin` output, you can use `lib.getBin cfg.package`. I personally would just drop the `.out` from both and call it good, though. Up to you.
