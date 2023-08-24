From: "OPNA2608" <OPNA2608@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] parrot: init at 1.6.0
Date: Thu, 24 Aug 2023 17:42:35 +0000
Message-ID: <250640.rc1304669474@nixpkgs.nixlore.dev>
In-Reply-To: <250640.patch.38955360ce72@nixpkgs.nixlore.dev>
References: <250640@nixpkgs.nixlore.dev> <250640.patch.38955360ce72@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/250640#discussion_r1304669474
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/parrot/default.nix b/pkgs/applications/audio/parrot/default.nix
> @@ -0,0 +1,51 @@
> [...]
> +  passthru.updateScript = nix-update-script { };
> +
> +  meta = {
> +    description = "A hassle-free Discord music bot";
> +    homepage = "https://github.com/aquelemiguel/parrot";
> +    license = lib.licenses.mit;
> +    maintainers = with lib.maintainers; [ gerg-l ];
> +    platforms = lib.platforms.all;

`buildRustPackage` sets `meta.platforms` to a list of targetable platforms as a default. Keeping `meta.platforms` unset here is preferred (from what I've seen), as `lib.platforms.all` includes platforms Rust can not target:

https://github.com/NixOS/nixpkgs/blob/7da17f587156ce3612117a3f48fdf8d61e00e8d2/pkgs/build-support/rust/build-rust-package/default.nix#L159-L170
```suggestion
```
