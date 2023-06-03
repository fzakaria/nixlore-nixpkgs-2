From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] nixos/matrix-synapse: Allow passing extras, discover extras from config
Date: Sat, 03 Jun 2023 00:43:36 +0000
Message-ID: <221318.rc1215043942@nixpkgs.nixlore.dev>
In-Reply-To: <221318.rc1137446127@nixpkgs.nixlore.dev>
References: <221318@nixpkgs.nixlore.dev> <221318.rc1137446127@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/221318#discussion_r1215043942
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/matrix-synapse/default.nix b/pkgs/servers/matrix-synapse/default.nix
> @@ -44,47 +46,93 @@ buildPythonApplication rec {
> [...]
> -  ] ++ lib.optional enableSystemd systemd
> -    ++ lib.optionals enableRedis [ hiredis txredisapi ];
> +  ]
> +  # extras
> +  ++ twisted.optional-dependencies.tls;
>  
> -  nativeCheckInputs = [ mock parameterized openssl ];
> +  passthru.optional-dependencies = with python3.pkgs; {

Looks like makeWrapper isn't the right tool for the job. Probably needs `wrapPython`? Not sure.

```
matrix-synapse-wrapped> building '/nix/store/2528iqizypzbizvqkg70xzgnfwibw462-matrix-synapse-wrapped-1.84.1.drv'
matrix-synapse-wrapped> -r-xr-xr-x 2 nobody nogroup 3.3K Jan  1  1970 /nix/store/gnk2pmcpwwnc4kb6634pmky1ryf16i64-matrix-synapse-1.84.1/bin/export_signing_key
matrix-synapse-wrapped> -r-xr-xr-x 2 nobody nogroup 3.3K Jan  1  1970 /nix/store/gnk2pmcpwwnc4kb6634pmky1ryf16i64-matrix-synapse-1.84.1/bin/generate_config
matrix-synapse-wrapped> -r-xr-xr-x 2 nobody nogroup 3.3K Jan  1  1970 /nix/store/gnk2pmcpwwnc4kb6634pmky1ryf16i64-matrix-synapse-1.84.1/bin/generate_log_config
matrix-synapse-wrapped> -r-xr-xr-x 2 nobody nogroup 3.3K Jan  1  1970 /nix/store/gnk2pmcpwwnc4kb6634pmky1ryf16i64-matrix-synapse-1.84.1/bin/generate_signing_key
matrix-synapse-wrapped> -r-xr-xr-x 2 nobody nogroup 3.3K Jan  1  1970 /nix/store/gnk2pmcpwwnc4kb6634pmky1ryf16i64-matrix-synapse-1.84.1/bin/hash_password
matrix-synapse-wrapped> -r-xr-xr-x 2 nobody nogroup 3.3K Jan  1  1970 /nix/store/gnk2pmcpwwnc4kb6634pmky1ryf16i64-matrix-synapse-1.84.1/bin/register_new_matrix_user
matrix-synapse-wrapped> -r-xr-xr-x 2 nobody nogroup 3.3K Jan  1  1970 /nix/store/gnk2pmcpwwnc4kb6634pmky1ryf16i64-matrix-synapse-1.84.1/bin/synapse_homeserver
matrix-synapse-wrapped> -r-xr-xr-x 2 nobody nogroup 3.3K Jan  1  1970 /nix/store/gnk2pmcpwwnc4kb6634pmky1ryf16i64-matrix-synapse-1.84.1/bin/synapse_port_db
matrix-synapse-wrapped> -r-xr-xr-x 2 nobody nogroup 3.3K Jan  1  1970 /nix/store/gnk2pmcpwwnc4kb6634pmky1ryf16i64-matrix-synapse-1.84.1/bin/synapse_review_recent_signups
matrix-synapse-wrapped> -r-xr-xr-x 2 nobody nogroup 3.3K Jan  1  1970 /nix/store/gnk2pmcpwwnc4kb6634pmky1ryf16i64-matrix-synapse-1.84.1/bin/synapse_worker
matrix-synapse-wrapped> -r-xr-xr-x 2 nobody nogroup 3.3K Jan  1  1970 /nix/store/gnk2pmcpwwnc4kb6634pmky1ryf16i64-matrix-synapse-1.84.1/bin/synctl
matrix-synapse-wrapped> -r-xr-xr-x 2 nobody nogroup 3.3K Jan  1  1970 /nix/store/gnk2pmcpwwnc4kb6634pmky1ryf16i64-matrix-synapse-1.84.1/bin/update_synapse_database
matrix-synapse-wrapped> 
matrix-synapse-wrapped> Builder called die: Cannot wrap '--set' because it is not an executable file
matrix-synapse-wrapped> Backtrace:
matrix-synapse-wrapped> 7 assertExecutable /nix/store/2y2nabl483f2ri15x11b4sv03ds6z15x-make-shell-wrapper-hook/nix-support/setup-hook
matrix-synapse-wrapped> 43 makeShellWrapper /nix/store/2y2nabl483f2ri15x11b4sv03ds6z15x-make-shell-wrapper-hook/nix-support/setup-hook
matrix-synapse-wrapped> 36 makeWrapper /nix/store/2y2nabl483f2ri15x11b4sv03ds6z15x-make-shell-wrapper-hook/nix-support/setup-hook
matrix-synapse-wrapped> 1552 genericBuild /nix/store/0swa08bbslxc9wbfixbcd196aa1117lx-stdenv-linux/setup
matrix-synapse-wrapped> 6 main /nix/store/6xg259477c90a229xwmb53pdfkn6ig3g-default-builder.sh
matrix-synapse-wrapped> 
```
