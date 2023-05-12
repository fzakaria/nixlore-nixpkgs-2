From: "konradmalik" <konradmalik@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rtx: init at 1.30.5
Date: Fri, 12 May 2023 20:33:47 +0000
Message-ID: <218450.rc1192771847@nixpkgs.nixlore.dev>
In-Reply-To: <218450.rc1134487047@nixpkgs.nixlore.dev>
References: <218450@nixpkgs.nixlore.dev> <218450.rc1134487047@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/218450#discussion_r1192771847
X-GitHub-Login: konradmalik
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

yeah, I think when I started this MR there was not nix-stuff on the upstream repo. Tests are now fixed in the same way as in upstream.
