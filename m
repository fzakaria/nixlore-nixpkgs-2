From: "7c6f434c" <7c6f434c@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] visidata: add missing deps, enable tests
Date: Wed, 16 Jun 2021 05:03:56 +0000
Message-ID: <127024.rc652352183@nixpkgs.nixlore.dev>
In-Reply-To: <127024.rc652287407@nixpkgs.nixlore.dev>
References: <127024@nixpkgs.nixlore.dev> <127024.rc652287407@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/127024#discussion_r652352183
X-GitHub-Login: 7c6f434c
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/visidata/default.nix b/pkgs/applications/misc/visidata/default.nix
> @@ -25,19 +33,59 @@ buildPythonApplication rec {
> [...]
> +    rm tests/edit-type.vd
> +
> +    # tests use git to compare outputs to references
> +    git init -b "test-reference"
> +    git config user.name "nobody"; git config user.email "no@where"
> +    git add .; git commit -m "test reference"
> +
> +    substituteInPlace dev/test.sh --replace "bin/vd" "$out/bin/vd"

Do we even run checkPhase in cross-builds? If so, maybe it should be conditionally disabled…
