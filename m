From: "zowoq" <zowoq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] jless: init at 0.7.1
Date: Thu, 10 Feb 2022 00:32:15 +0000
Message-ID: <158834.rc803204259@nixpkgs.nixlore.dev>
In-Reply-To: <158834.patch.e646b64ebbfd@nixpkgs.nixlore.dev>
References: <158834@nixpkgs.nixlore.dev> <158834.patch.e646b64ebbfd@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/158834#discussion_r803204259
X-GitHub-Login: zowoq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/jless/default.nix b/pkgs/development/tools/jless/default.nix
> @@ -0,0 +1,25 @@
> [...]
> +    repo = "jless";
> +    rev = "v${version}";
> +    sha256 = "sha256-gBqyo/N/qF6HCTUrSKNVLiL1fc/JTfip1kNpNCBzRT8=";
> +  };
> +
> +  cargoSha256 = "sha256-PbX61RVbrI2kTuyXK+LhQdJDvNo3KjIQH5eBbL6iUBM=";
> +
> +  doCheck = false;

If it is only a couple of tests that fail they can be selectively disabled via `checkFlags`.

https://github.com/NixOS/nixpkgs/blob/00be9c5821622fefc6da17a664b1a536a5cbe5f7/pkgs/tools/misc/miniserve/default.nix#L28-L31

If a lot of the tests fail `doCheck = false` is fine but please add a comment.
