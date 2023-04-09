From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] promscale: 0.10.0 -> 0.17.0
Date: Sun, 09 Apr 2023 02:05:38 +0000
Message-ID: <220812.rc1161180677@nixpkgs.nixlore.dev>
In-Reply-To: <220812.patch.0e191c7ec12e@nixpkgs.nixlore.dev>
References: <220812@nixpkgs.nixlore.dev> <220812.patch.0e191c7ec12e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/220812#discussion_r1161180677
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/sql/postgresql/ext/promscale_extension.nix b/pkgs/servers/sql/postgresql/ext/promscale_extension.nix
> @@ -0,0 +1,60 @@
> [...]
> +
> +  cargoSha256 = "sha256-vq/R9Kd0a9ckgEYm9Kt2J+RdyiHHYVutNEM4dcRViUo=";
> +
> +  cargoPatches = [
> +    # there is a duplicate definition in the lock file which fails to build with buildRustPackage
> +    (fetchpatch {
> +      name = "cargo-vendor.patch";
> +      url = "https://patch-diff.githubusercontent.com/raw/timescale/promscale_extension/pull/611.patch";

```suggestion
      url = "https://github.com/timescale/promscale_extension/commit/3cef3f26f72ebf52d8800910ea655cac09312c57.patch";
```
we want to use an url which does not change if more things are pushed to the PR
