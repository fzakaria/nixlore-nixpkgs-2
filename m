From: "winterqt" <winterqt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cargo-pgx: init at 0.4.5
Date: Thu, 11 Aug 2022 06:52:55 +0000
Message-ID: <185767.rc943149789@nixpkgs.nixlore.dev>
In-Reply-To: <185767.patch.1d794cfd0689@nixpkgs.nixlore.dev>
References: <185767@nixpkgs.nixlore.dev> <185767.patch.1d794cfd0689@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/185767#discussion_r943149789
X-GitHub-Login: winterqt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/rust/cargo-pgx/default.nix b/pkgs/development/tools/rust/cargo-pgx/default.nix
> @@ -0,0 +1,26 @@
> [...]
> +
> +rustPlatform.buildRustPackage rec {
> +  pname = "cargo-pgx";
> +  version = "0.4.5";
> +
> +  src = fetchCrate {
> +    inherit version;
> +    crateName = "cargo-pgx";

`fetchCrate` supports passing `crateName` as `pname`, so we can use the `inherit` for that as well:

```suggestion
    inherit pname version;
```
