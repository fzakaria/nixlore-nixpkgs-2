From: "andir" <andir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] rustPlatform.buildRustPackage: support direct use of Cargo.lock
Date: Sun, 09 May 2021 23:25:55 +0000
Message-ID: <122158.rc628958022@nixpkgs.nixlore.dev>
In-Reply-To: <122158.patch.2f46d77e2806@nixpkgs.nixlore.dev>
References: <122158@nixpkgs.nixlore.dev> <122158.patch.2f46d77e2806@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/122158#discussion_r628958022
X-GitHub-Login: andir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/rust/import-cargo-lock.nix b/pkgs/build-support/rust/import-cargo-lock.nix
> @@ -0,0 +1,142 @@
> [...]
> +        tar xf "${crateTarball}" -C $out --strip-components=1
> +
> +        # Cargo is happy with largely empty metadata.
> +        printf '{"files":{},"package":"${pkg.checksum}"}' > "$out/.cargo-checksum.json"
> +      ''
> +      else if gitParts != null then
> +      let
> +        sha256 = gitShaOutputHash.${gitParts.sha} or lib.fakeHash;

Is passing the fake hash implicitly a good idea here? Maybe we should at least also log some tracing so the users gets a heads-up on why that is happening and where the hash-mismatch will come from.
