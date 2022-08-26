From: "pennae" <pennae@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] buildRustPackage: fix overrideAttrs
Date: Fri, 26 Aug 2022 17:01:07 +0000
Message-ID: <179392.rc956236355@nixpkgs.nixlore.dev>
In-Reply-To: <179392.patch.dd72c5b14267@nixpkgs.nixlore.dev>
References: <179392@nixpkgs.nixlore.dev> <179392.patch.dd72c5b14267@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/179392#discussion_r956236355
X-GitHub-Login: pennae
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/rust/build-rust-package/default.nix b/pkgs/build-support/rust/build-rust-package/default.nix
> @@ -15,145 +15,149 @@
> [...]
> +    };
> +
> +    cargoDeps =
> +      if cargoVendorDir != null then null
> +      else if cargoLock != null then importCargoLock cargoLock
> +      else
> +        fetchCargoTarball ({
> +          src = finalAttrs.src or "";

```suggestion
          src = finalAttrs.src or null;
```
probably not meaningful anyway, but keeping the default unchanged seems nicer
