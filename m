From: "euank" <euank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] k3s: test all versions
Date: Mon, 13 Feb 2023 15:36:58 +0000
Message-ID: <215482.rc1104640008@nixpkgs.nixlore.dev>
In-Reply-To: <215482.rc1103631313@nixpkgs.nixlore.dev>
References: <215482@nixpkgs.nixlore.dev> <215482.rc1103631313@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/215482#discussion_r1104640008
X-GitHub-Login: euank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/k3s/default.nix b/nixos/tests/k3s/default.nix
> @@ -1,9 +1,21 @@
> [...]
> +    inherit (pkgs)
> +      k3s
> +      k3s_1_23
> +      k3s_1_24
> +      k3s_1_25
> +      k3s_1_26
> +      ;
> +  };

We could also `allK3s = lib.filterAttrs (n: _: lib.strings.hasPrefix "k3s_" n) pkgs;` if we wanted, right?

It does feel like avoiding hardcoding this list here would be nice. Especially once the update script can add a new major version, it would be nice for it to get tested without having to remember to also update this file... though I guess it will still require updating `all-packages.nix` for new major versions regardless.
