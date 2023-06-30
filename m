From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] cockroachdb-bin: init at 23.1.7
Date: Fri, 30 Jun 2023 08:47:09 +0000
Message-ID: <240683.rc1247610281@nixpkgs.nixlore.dev>
In-Reply-To: <240683@nixpkgs.nixlore.dev>
References: <240683@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/240683#discussion_r1247610281
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/sql/cockroachdb/default.nix b/pkgs/servers/sql/cockroachdb/default.nix
> @@ -1,70 +1,52 @@
> [...]
> -  inherit nativeBuildInputs buildInputs;
> +  # For several reasons building cockroach from source has become
> +  # nearly imposible. See https://github.com/NixOS/nixpkgs/pull/152626
> +  # Therefore we use the pre-build release binary and wrap it with buildFHSUserEnv to
> +  # work on nix.
> +  # You can generate the hashes with
> +  # nix-prefetch-url --type sha256 --unpack ...
> +  src = fetchTarball (lib.getAttr stdenv.system {

`fetchTarball` is forbidden in restricted mode. Use `fetchurl` instead.
