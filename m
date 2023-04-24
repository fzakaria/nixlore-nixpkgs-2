From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] flashrom-stable: init at v1.1
Date: Mon, 24 Apr 2023 09:22:30 +0000
Message-ID: <217250.rc1175013786@nixpkgs.nixlore.dev>
In-Reply-To: <217250.patch.2b920e5a082f@nixpkgs.nixlore.dev>
References: <217250@nixpkgs.nixlore.dev> <217250.patch.2b920e5a082f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/217250#discussion_r1175013786
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/flashrom-stable/default.nix b/pkgs/tools/misc/flashrom-stable/default.nix
> @@ -0,0 +1,36 @@
> [...]
> +stdenv.mkDerivation rec {
> +  pname = "flashrom-stable";
> +  version = "1.1";
> +
> +  src = fetchgit {
> +    url = "https://review.coreboot.org/flashrom-stable";
> +    rev = "272aae888ce5abf5e999d750ee4577407db32246";
> +    sha256 = "sha256-DR4PAING69+TMsyycGxt1cu0ba1tTlG36+H/pJ0oP4E=";

```suggestion
    hash = "sha256-DR4PAING69+TMsyycGxt1cu0ba1tTlG36+H/pJ0oP4E=";
```

Since you are using an SRI hash, we don't have to rely on the `sha256` attribute.
