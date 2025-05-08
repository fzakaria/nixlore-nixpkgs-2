From: "antonmosich" <antonmosich@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] beetsPackages.filetote: init at 1.0.1
Date: Thu, 08 May 2025 16:47:25 +0000
Message-ID: <257943.rc2080094571@nixpkgs.nixlore.dev>
In-Reply-To: <257943.patch.1430e94237ef@nixpkgs.nixlore.dev>
References: <257943@nixpkgs.nixlore.dev> <257943.patch.1430e94237ef@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/257943#discussion_r2080094571
X-GitHub-Login: antonmosich
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/audio/beets/plugins/filetote.nix b/pkgs/tools/audio/beets/plugins/filetote.nix
> @@ -0,0 +1,90 @@
> [...]
> +    "tests/test_cli_operation.py"
> +    "tests/test_pruning.py"
> +    "tests/test_version.py"
> +  ];
> +
> +  preCheck = ''
> +    export HOME=$(mktemp -d)
> +  '';

This can be replaced with `writableTmpDirAsHomeHook` in `nativeCheckInputs`.
