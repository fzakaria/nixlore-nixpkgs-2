From: "turion" <turion@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] CockroachDB: 20.1.8 -> {20.2.18, 21.1.13, 21.2.4}
Date: Thu, 30 Dec 2021 18:18:18 +0000
Message-ID: <152626.rc776826761@nixpkgs.nixlore.dev>
In-Reply-To: <152626.rc776665826@nixpkgs.nixlore.dev>
References: <152626@nixpkgs.nixlore.dev> <152626.rc776665826@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/152626#discussion_r776826761
X-GitHub-Login: turion
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/sql/cockroachdb/default.nix b/pkgs/servers/sql/cockroachdb/default.nix
> @@ -1,70 +1,24 @@
> [...]
> -  goPackagePath = "github.com/cockroachdb/cockroach";
> -
> -  src = fetchurl {
> -    url = "https://binaries.cockroachdb.com/cockroach-v${version}.src.tgz";
> -    sha256 = "0mm3hfr778c7djza8gr1clwa8wca4d3ldh9hlg80avw4x664y5zi";
> +# https://www.cockroachlabs.com/docs/releases/release-support-policy.html
> +
> +self: {

I had a look around, and I think it should be `{ callPackage }: {` here, and then `callPackage` instead of `import` in `all-packages.nix` as well.

```suggestion
{ callPackage }: {
```
