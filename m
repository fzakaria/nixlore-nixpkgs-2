From: "danieldk" <danieldk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] buildRustPackage: add `cargoHash` for SRI hashes of vendored deps
Date: Sun, 08 Nov 2020 16:36:58 +0000
Message-ID: <103118.rc519448016@nixpkgs.nixlore.dev>
In-Reply-To: <103118.rc519446126@nixpkgs.nixlore.dev>
References: <103118@nixpkgs.nixlore.dev> <103118.rc519446126@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/103118#discussion_r519448016
X-GitHub-Login: danieldk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/rust/default.nix b/pkgs/build-support/rust/default.nix
> @@ -11,7 +11,13 @@
> [...]
>  { name ? "${args.pname}-${args.version}"
> -, cargoSha256 ? "unset"
> +
> +  # SRI hash
> +, cargoHash ? ""
> +
> +  # Legacy hash
> +, cargoSha256 ? ""

I know that SRI hashes are already used in `nixpkgs` but I am not sure if we endorse them yet. I am also not sure whether with stable Nix will actually generate them for you.
