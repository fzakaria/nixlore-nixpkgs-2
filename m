From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ripunzip: init at 1.1.0
Date: Tue, 02 Jan 2024 13:26:07 +0000
Message-ID: <214029.rc1439447768@nixpkgs.nixlore.dev>
In-Reply-To: <214029.patch.935d25c7e6ad@nixpkgs.nixlore.dev>
References: <214029@nixpkgs.nixlore.dev> <214029.patch.935d25c7e6ad@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/214029#discussion_r1439447768
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ri/ripunzip/package.nix b/pkgs/by-name/ri/ripunzip/package.nix
> @@ -0,0 +1,49 @@
> [...]
> +  buildInputs = [ openssl ] ++
> +    lib.optionals stdenv.isDarwin [ darwin.apple_sdk.frameworks.Security darwin.apple_sdk.frameworks.SystemConfiguration ];
> +  nativeBuildInputs = [ pkg-config ];
> +
> +  setupHook = ./setup-hook.sh;
> +
> +  passthru.tests = {
> +    fetchzipWithRipunzip = testers.invalidateFetcherByDrvHash (fetchzip.override { unzip = ripunzip; } ) {

```suggestion
    fetchzipWithRipunzip = testers.invalidateFetcherByDrvHash (fetchzip.override { unzip = ripunzip; }) {
```
