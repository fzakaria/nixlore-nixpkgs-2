From: "afnanenayet" <afnanenayet@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] diffsitter: init at 0.7.1
Date: Fri, 27 Aug 2021 15:39:38 +0000
Message-ID: <130835.rc697539306@nixpkgs.nixlore.dev>
In-Reply-To: <130835.rc673877969@nixpkgs.nixlore.dev>
References: <130835@nixpkgs.nixlore.dev> <130835.rc673877969@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/130835#discussion_r697539306
X-GitHub-Login: afnanenayet
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/text/diffsitter/default.nix b/pkgs/tools/text/diffsitter/default.nix
> @@ -0,0 +1,26 @@
> [...]
> +  version = "0.6.6";
> +
> +  src = fetchFromGitHub {
> +    owner = "afnanenayet";
> +    repo = pname;
> +    rev = "v${version}";
> +    sha256 = "sha256-I4DruNglY8iok+UN/nvlKoqQJgL+F9O+9S0+64lk7OE=";
> +    fetchSubmodules = true;

@bbigras would you be willing to test that the PR works? It seems complete on my end but I don't have an arch or nix machine so I want some real-world confirmation that this works as intended. If I get some confirmation I'll feel much better about merging it.

You simply need to build with `cargo build --release --locked --no-default-features --features dynamic-grammar-libs,better-build-info` (I suggest better-build-info for published releases).

@SuperSandro2000 I had to remove rust files because cargo won't include the grammar source files in the build output for the build script to compile if it sees any rust files in the subdirectory, which causes build errors.
