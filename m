From: "danieldk" <danieldk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] rustPlatform.buildRustPackage: support direct use of Cargo.lock
Date: Mon, 10 May 2021 13:04:15 +0000
Message-ID: <122158.rc629340966@nixpkgs.nixlore.dev>
In-Reply-To: <122158.rc628958022@nixpkgs.nixlore.dev>
References: <122158@nixpkgs.nixlore.dev> <122158.rc628958022@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/122158#discussion_r629340966
X-GitHub-Login: danieldk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/rust/import-cargo-lock.nix b/pkgs/build-support/rust/import-cargo-lock.nix
> @@ -0,0 +1,142 @@
> [...]
> +        tar xf "${crateTarball}" -C $out --strip-components=1
> +
> +        # Cargo is happy with largely empty metadata.
> +        printf '{"files":{},"package":"${pkg.checksum}"}' > "$out/.cargo-checksum.json"
> +      ''
> +      else if gitParts != null then
> +      let
> +        sha256 = gitShaOutputHash.${gitParts.sha} or lib.fakeHash;

Updated to throw an error. Example:
```
error: No hash was found while vendoring the git dependency rand-0.8.3. You can add
       a hash through the `outputHash` argument of `importCargoLock`:

       outputHash = {
         "rand-0.8.3" = "<hash>";
       };

       If you use `buildRustPackage`, you can add this attribute to the `cargoLock`
       attribute set.
(use '--show-trace' to show detailed location information)
```
