From: "maxbrunet" <maxbrunet@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rtx: init at 1.30.5
Date: Mon, 13 Mar 2023 18:54:03 +0000
Message-ID: <218450.rc1134487047@nixpkgs.nixlore.dev>
In-Reply-To: <218450.patch.66cbf0144b06@nixpkgs.nixlore.dev>
References: <218450@nixpkgs.nixlore.dev> <218450.patch.66cbf0144b06@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/218450#discussion_r1134487047
X-GitHub-Login: maxbrunet
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/rtx/default.nix b/pkgs/tools/misc/rtx/default.nix
> @@ -0,0 +1,52 @@
> [...]
> +  cargoSha256 = "sha256-+asY1zDAoiniRxCqlZOjlQMEgvjA0Y5K5SZT0y0qCRY=";
> +
> +  # perl because: https://docs.rs/openssl/0.10.45/openssl/#vendored
> +  nativeBuildInputs = [ perl installShellFiles ];
> +  buildInputs = lib.optionals stdenvNoCC.isDarwin [ Security ];
> +
> +  # tests initialization script fails (not any particular test)
> +  # with `~/data/plugins/tiny/bin/list-aliases no such file or directory`

During the tests, `HOME` is `./test`: [jdxcode/rtx@`v1.22.6`/src/test.rs#L15-L18](https://github.com/jdxcode/rtx/blob/v1.22.6/src/test.rs#L15-L18)

The `no such file or directory` error likely refers to the program in the shebang being missing: [jdxcode/rtx@`v1.22.6`/test/data/plugins/tiny/bin/list-aliases#L1](https://github.com/jdxcode/rtx/blob/v1.22.6/test/data/plugins/tiny/bin/list-aliases#L1)

That's why the upstream flake patches them.
