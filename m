From: "bachp" <bachp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixos/lighthouse: initial lighthouse ethereum service
Date: Thu, 08 Jul 2021 08:48:01 +0000
Message-ID: <128984.rc665996610@nixpkgs.nixlore.dev>
In-Reply-To: <128984.rc665792157@nixpkgs.nixlore.dev>
References: <128984@nixpkgs.nixlore.dev> <128984.rc665792157@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/128984#discussion_r665996610
X-GitHub-Login: bachp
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

I would like to keep it explicit as it is not obvious that the tests need make.
