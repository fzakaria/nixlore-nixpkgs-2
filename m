From: "symphorien" <symphorien@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] cassandra-cpp-driver: init at 2.16.2
Date: Mon, 06 Jun 2022 12:01:53 +0000
Message-ID: <176535.rc890080738@nixpkgs.nixlore.dev>
In-Reply-To: <176535.r996511963@nixpkgs.nixlore.dev>
References: <176535@nixpkgs.nixlore.dev> <176535.r996511963@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/176535#discussion_r890080738
X-GitHub-Login: symphorien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/cassandra-cpp/default.nix b/pkgs/development/libraries/cassandra-cpp/default.nix
> @@ -0,0 +1,34 @@
> [...]
> +      rev = "refs/tags/${version}";
> +      sha256 = "sha256-NAvaRLhEvFjSmXcyM039wLC6IfLws2rkeRpbE5eL/rQ=";
> +    };
> +
> +    LIBUV_ROOT_DIR = "${pkgs.libuv}/";
> +    nativeBuildInputs = with pkgs; [
> +      cmake
> +      zlib libuv openssl.dev

zlib libuv and openssl are presumably buildInputs. You can set `strictDeps = true` to check.
