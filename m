From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] minimal-bootstrap.gnumake: init at 4.4.1
Date: Wed, 10 May 2023 14:29:58 +0000
Message-ID: <231019.rc1190000172@nixpkgs.nixlore.dev>
In-Reply-To: <231019.rc1189852243@nixpkgs.nixlore.dev>
References: <231019@nixpkgs.nixlore.dev> <231019.rc1189852243@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/231019#discussion_r1190000172
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/minimal-bootstrap/gnupatch/default.nix b/pkgs/os-specific/linux/minimal-bootstrap/gnupatch/default.nix
> @@ -0,0 +1,96 @@
> [...]
> +  alias CC="tcc ${lib.concatStringsSep " " CFLAGS}"
> +  ${lib.concatMapStringsSep "\n" (f: "CC -c ${f}") sources}
> +
> +  # Link
> +  CC -static -o patch ${lib.concatStringsSep " " objects}
> +
> +  # Check
> +  ./patch --version

Cross will become relevant when we are "replacing" packages e.g. building GCC with tcc, but yes this stuff is before that so it doesn't matter so much.
