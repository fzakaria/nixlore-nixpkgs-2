From: "turion" <turion@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cockroachdb: 20.1.8 -> {20.1.17, 20.2.14, 21.1.7}
Date: Sun, 19 Sep 2021 18:28:19 +0000
Message-ID: <124378.rc711784137@nixpkgs.nixlore.dev>
In-Reply-To: <124378.patch.b6be19a3de25@nixpkgs.nixlore.dev>
References: <124378@nixpkgs.nixlore.dev> <124378.patch.b6be19a3de25@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/124378#discussion_r711784137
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
> +  cockroachdb_20_1 = self.lib.warn "Upstream support for v20.1 ends on 2021-11-12, please upgrade" (self.callPackage ./gopkg.nix {});

```suggestion
  cockroachdb_20_1 = self.lib.warn ''
    Upstream support for Cockroach v20.1 ends on 2021-11-12.
    Please upgrade by using the `cockroachdb_20_2` or `cockroachdb_21_1` package,
    or prepare to be automatically updated as the old version will be removed after that date.
  '' (self.callPackage ./gopkg.nix {});
```

I guess we can make the message a bit more descriptive so that people know what to do
