From: "cole-h" <cole-h@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/please: init module
Date: Thu, 29 Sep 2022 00:55:11 +0000
Message-ID: <192671.rc982972579@nixpkgs.nixlore.dev>
In-Reply-To: <192671.patch.159d64a73ab5@nixpkgs.nixlore.dev>
References: <192671@nixpkgs.nixlore.dev> <192671.patch.159d64a73ab5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/192671#discussion_r982972579
X-GitHub-Login: cole-h
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/security/please.nix b/nixos/modules/security/please.nix
> @@ -0,0 +1,93 @@
> [...]
> +        jim_please = {
> +          name = "jim";
> +          type = "edit";
> +          target = "root";
> +          rule = "^/etc/please(\.d/[\w.-]+)?\.ini$";
> +          editmode = 600;
> +          require_pass = false;
> +          exitcmd = "/usr/bin/please -c %{NEW}";

This should not reference `/usr/bin`.
