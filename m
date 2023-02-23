From: "winterqt" <winterqt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] `rover` 0.5.1 -> 0.11.0, with darwin support
Date: Thu, 23 Feb 2023 01:35:28 +0000
Message-ID: <215180.rc1115165818@nixpkgs.nixlore.dev>
In-Reply-To: <215180.patch.db8170d30796@nixpkgs.nixlore.dev>
References: <215180@nixpkgs.nixlore.dev> <215180.patch.db8170d30796@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/215180#discussion_r1115165818
X-GitHub-Login: winterqt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/rover/default.nix b/pkgs/development/tools/rover/default.nix
> @@ -41,10 +55,10 @@ rustPlatform.buildRustPackage rec {
> [...]
> -    description = "A CLI for managing and maintaining graphs with Apollo Studio";
> +    description = "A CLI for interacting with ApolloGraphQL's developer tooling, including managing self-hosted and GraphOS graphs.";
>      homepage = "https://www.apollographql.com/docs/rover";
>      license = licenses.mit;
> -    maintainers = [ maintainers.ivanbrennan ];
> -    platforms = ["x86_64-linux"];
> +    maintainers = [ maintainers.ivanbrennan maintainers.aaronarinder ];
> +    platforms = ["x86_64-linux" "aarch64-darwin"];

You should just omit it entirely if it works on both Linux and Darwin. Right now, you're limiting it to just x86_64-linux and aarch64-darwin, when aarch64 and x86_64 versions of those systems.
