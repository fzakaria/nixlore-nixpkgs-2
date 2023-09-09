From: "yu-re-ka" <yu-re-ka@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/4]_matrix-synapse.plugins.matrix-synapse-s3-storag?= =?utf-8?q?e-provider:_add_missin=E2=80=A6?=
Date: Sat, 09 Sep 2023 10:42:37 +0000
Message-ID: <249278.rc1320536503@nixpkgs.nixlore.dev>
In-Reply-To: <249278.patch.7e8a5f340398@nixpkgs.nixlore.dev>
References: <249278@nixpkgs.nixlore.dev> <249278.patch.7e8a5f340398@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/249278#discussion_r1320536503
X-GitHub-Login: yu-re-ka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/matrix-synapse/plugins/s3-storage-provider.nix b/pkgs/servers/matrix-synapse/plugins/s3-storage-provider.nix
> @@ -16,13 +30,26 @@ buildPythonPackage rec {
> [...]
> +  buildInputs = [
> +    matrix-synapse-unwrapped
> +  ];
> +
> +  propagatedBuildInputs = [
> +    boto3
> +    humanize
> +    psycopg2

psycopg2 etc. are implied in `matrix-synapse-unwrapped.propagatedBuildInputs`. I would prefer if this stayed in sync with the exact inputs used by synapse (only listing inputs that are not supplied by synapse here)
