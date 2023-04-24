From: "rvarago" <rvarago@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ravedude: init at 0.1.5
Date: Mon, 24 Apr 2023 14:11:06 +0000
Message-ID: <227627.rc1175346621@nixpkgs.nixlore.dev>
In-Reply-To: <227627.rc1174653507@nixpkgs.nixlore.dev>
References: <227627@nixpkgs.nixlore.dev> <227627.rc1174653507@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/227627#discussion_r1175346621
X-GitHub-Login: rvarago
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/rust/ravedude/default.nix b/pkgs/development/tools/rust/ravedude/default.nix
> @@ -0,0 +1,30 @@
> [...]
> +
> +rustPlatform.buildRustPackage rec {
> +  pname = "ravedude";
> +  version = "0.1.5";
> +
> +  src = fetchCrate {
> +    inherit pname version;
> +    sha256 = "wcY9fvfIn1pWMAh5FI/QFl18CV2xjmRGSwwoRfGvujo=";

Good idea, thanks for pointing it out.

I had to prefix the hash with its type, to make it [SRI-compatible](https://github.com/NixOS/rfcs/pull/131). Otherwise, the build would fail as it cannot infer the algorithm:

```
error: hash 'wcY9fvfIn1pWMAh5FI/QFl18CV2xjmRGSwwoRfGvujo=' does not include a type, nor is the type otherwise known from context
```

Also, judging by some PRs merged lately, I reckon that's preferred.
