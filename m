From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] minimal-bootstrap.gnumake: init at 4.4.1
Date: Wed, 10 May 2023 12:41:16 +0000
Message-ID: <231019.rc1189852243@nixpkgs.nixlore.dev>
In-Reply-To: <231019.patch.575171d619d0@nixpkgs.nixlore.dev>
References: <231019@nixpkgs.nixlore.dev> <231019.patch.575171d619d0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/231019#discussion_r1189852243
X-GitHub-Login: SuperSandro2000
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

This looks fishy for cross friendliness
