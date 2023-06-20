From: "figsoda" <figsoda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cargo-local-registry: init at 0.2.3
Date: Tue, 20 Jun 2023 23:56:59 +0000
Message-ID: <238677.rc1236016708@nixpkgs.nixlore.dev>
In-Reply-To: <238677.rc1235557433@nixpkgs.nixlore.dev>
References: <238677@nixpkgs.nixlore.dev> <238677.rc1235557433@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/238677#discussion_r1236016708
X-GitHub-Login: figsoda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/rust/cargo-local-registry/default.nix b/pkgs/development/tools/rust/cargo-local-registry/default.nix
> @@ -0,0 +1,53 @@
> [...]
> +
> +  # tests require internet access
> +  doCheck = false;
> +
> +  # Cargo.lock is outdated
> +  preConfigure = ''
> +    cargo metadata --offline
> +  '';

It does, but it also updates Cargo.lock since it tries to resolve the dependency graph
