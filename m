From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] reshape: init at 0.6.1
Date: Wed, 25 Jan 2023 05:13:58 +0000
Message-ID: <211357.rc1086212178@nixpkgs.nixlore.dev>
In-Reply-To: <211357.patch.398117d5b9bc@nixpkgs.nixlore.dev>
References: <211357@nixpkgs.nixlore.dev> <211357.patch.398117d5b9bc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/211357#discussion_r1086212178
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/reshape/default.nix b/pkgs/development/tools/reshape/default.nix
> @@ -0,0 +1,36 @@
> [...]
> +  cargoPatches = [
> +    ./add-Cargo.lock.patch
> +  ];
> +
> +  cargoHash = "sha256-UL/vP8055JRbbf5bqf0V3wGh+iF9ztVhyoMrtNs/c+4=";
> +
> +  # Disabled because requires a running Postgres instance.
> +  doCheck = false;

You can use `postgresqlTestHook` to spin up a temporary postgresql instance for testing.
