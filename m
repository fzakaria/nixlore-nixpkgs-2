From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixos/lighthouse: initial lighthouse ethereum service
Date: Fri, 08 Oct 2021 14:12:37 +0000
Message-ID: <128984.rc725048387@nixpkgs.nixlore.dev>
In-Reply-To: <128984.rc665792157@nixpkgs.nixlore.dev>
References: <128984@nixpkgs.nixlore.dev> <128984.rc665792157@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/128984#discussion_r725048387
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/blockchains/lighthouse/default.nix b/pkgs/applications/blockchains/lighthouse/default.nix
> @@ -0,0 +1,76 @@
> [...]
> +    # Version detection requires git to be present
> +    leaveDotGit = true;
> +  };
> +
> +  # LevelDB can't be unvendored and it requires cmake to be built
> +  nativeBuildInputs = [ pkg-config cmake protobuf git ];
> +  buildInputs = [ openssl zlib bzip2 leveldb ];
> +  checkInputs = [ nodePackages.ganache-cli curl gnumake ];

make will never leave the stdenv with a very high certainty because a giant amount of packages expects to just be there and you can't really compile a lot without make anyway. Because of that it is very uncommon that make is used as an input somewhere which means that this could cause more harm and unexpected things to happen in the long run than the documentation part it serves here.
