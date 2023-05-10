From: "emilytrau" <emilytrau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] minimal-bootstrap.gnumake: init at 4.4.1
Date: Wed, 10 May 2023 13:14:26 +0000
Message-ID: <231019.rc1189894317@nixpkgs.nixlore.dev>
In-Reply-To: <231019.rc1189852243@nixpkgs.nixlore.dev>
References: <231019@nixpkgs.nixlore.dev> <231019.rc1189852243@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/231019#discussion_r1189894317
X-GitHub-Login: emilytrau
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

cross is explicitly not a supported configuration at this stage as it would be impossible to test with the only currently supported platform. it may merit a revisit down the line when it might be more viable we shall see
