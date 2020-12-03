From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] buildRustPackage: add `cargoHash` for SRI hashes of vendored deps
Date: Thu, 03 Dec 2020 08:19:01 +0000
Message-ID: <103118.rc534893554@nixpkgs.nixlore.dev>
In-Reply-To: <103118.rc519446126@nixpkgs.nixlore.dev>
References: <103118@nixpkgs.nixlore.dev> <103118.rc519446126@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/103118#discussion_r534893554
X-GitHub-Login: Mic92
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

> I know that SRI hashes are already used in `nixpkgs` but I am not sure if we endorse them yet. I am also not sure whether with stable Nix will actually generate them for you.

It won't generate it but you can convert it and it will understand it.
