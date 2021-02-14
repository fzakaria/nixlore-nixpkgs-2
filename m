From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python39Packages.fixtures: fix build
Date: Sun, 14 Feb 2021 07:57:22 +0000
Message-ID: <112854.rc575769888@nixpkgs.nixlore.dev>
In-Reply-To: <112854.patch.77cf2ac9364d@nixpkgs.nixlore.dev>
References: <112854@nixpkgs.nixlore.dev> <112854.patch.77cf2ac9364d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/112854#discussion_r575769888
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/fixtures/default.nix b/pkgs/development/python-modules/fixtures/default.nix
> @@ -17,7 +18,23 @@ buildPythonPackage rec {
> [...]
> +    (fetchpatch {
> +       url = "https://salsa.debian.org/openstack-team/python/python-fixtures/-/raw/debian/victoria/debian/patches/remove-broken-monkey-patch-test.patch";
> +       sha256 = "1s3hg2zmqc4shmnf90kscphzj5qlqpxghzw2a59p8f88zrbsj97r";
> +    })
> +  ];
> +
> +  propagatedBuildInputs = [
> +    pbr

it said `setup_requires`, so it should go in `nativeBuildInputs`.
