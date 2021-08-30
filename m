From: "turion" <turion@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cockroachdb: 20.1.8 -> {20.1.17, 20.2.14, 21.1.7}
Date: Mon, 30 Aug 2021 07:15:18 +0000
Message-ID: <124378.rc698248706@nixpkgs.nixlore.dev>
In-Reply-To: <124378.rc698248505@nixpkgs.nixlore.dev>
References: <124378@nixpkgs.nixlore.dev> <124378.rc698248505@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/124378#discussion_r698248706
X-GitHub-Login: turion
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/sql/cockroachdb/default.nix b/pkgs/servers/sql/cockroachdb/default.nix
> @@ -1,70 +1,12 @@
> [...]
> -
> -  goPackagePath = "github.com/cockroachdb/cockroach";
> -
> -  src = fetchurl {
> -    url = "https://binaries.cockroachdb.com/cockroach-v${version}.src.tgz";
> -    sha256 = "0mm3hfr778c7djza8gr1clwa8wca4d3ldh9hlg80avw4x664y5zi";
> +self: {
> +  cockroachdb_20_1 = self.callPackage ./gopkg.nix {};

This would have the advantage that it could be called `cockroachdb_20` and `cockroachdb_21`.
