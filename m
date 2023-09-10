From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/4]_matrix-synapse.plugins.matrix-synapse-s3-storag?= =?utf-8?q?e-provider:_add_missin=E2=80=A6?=
Date: Sun, 10 Sep 2023 14:18:14 +0000
Message-ID: <249278.rc1320778892@nixpkgs.nixlore.dev>
In-Reply-To: <249278.rc1320536503@nixpkgs.nixlore.dev>
References: <249278@nixpkgs.nixlore.dev> <249278.rc1320536503@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/249278#discussion_r1320778892
X-GitHub-Login: fabaff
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

Makes no sense to do it different with this plugin, change reverted.
