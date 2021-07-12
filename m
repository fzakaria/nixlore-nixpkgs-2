From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] swayr: init at 0.6.1
Date: Mon, 12 Jul 2021 01:12:47 +0000
Message-ID: <129902.rc667567282@nixpkgs.nixlore.dev>
In-Reply-To: <129902.patch.51dbc48b3bae@nixpkgs.nixlore.dev>
References: <129902@nixpkgs.nixlore.dev> <129902.patch.51dbc48b3bae@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/129902#discussion_r667567282
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/wayland/swayr/default.nix b/pkgs/tools/wayland/swayr/default.nix
> @@ -0,0 +1,30 @@
> [...]
> +    rev = "v${version}";
> +    sha256 = "sha256:018qdpl1wabk88rnrlwa2nq5h88hhbh1sv33mcpvwipvhb9q8s90";
> +  };
> +
> +  cargoSha256 = "sha256:0m3cf7i703fkpdr2ap5r5qpwmpcfld745vfwvdf9ll3njmprhj6c";
> +
> +  # only one check which fails with
> +  # thread 'config::test_load_config' panicked at 'called `Result::unwrap()` on an `Err` value: Os { code: 13, kind: PermissionDenied, message: "Permission denied" }', src/config.rs:249:14

It checks for a config dir https://git.sr.ht/~tsdh/swayr/tree/main/item/src/config.rs#L249

Maybe point $HOME to $TMP and you maybe need to create the directory.
