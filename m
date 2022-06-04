From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixUnstable = nixStable
Date: Sat, 04 Jun 2022 12:41:37 +0000
Message-ID: <175603.rc889526297@nixpkgs.nixlore.dev>
In-Reply-To: <175603.patch.f888642ec699@nixpkgs.nixlore.dev>
References: <175603@nixpkgs.nixlore.dev> <175603.patch.f888642ec699@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/175603#discussion_r889526297
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/package-management/nix/default.nix b/pkgs/tools/package-management/nix/default.nix
> @@ -87,15 +87,5 @@ in lib.makeExtensible (self: {
> [...]
> -    src = fetchFromGitHub {
> -      owner = "NixOS";
> -      repo = "nix";
> -      rev = "af23d38019a47e5bb4cd6585a1678b37c957130c";
> -      sha256 = "sha256-RH77Y4IhbTofNYlLQSGKLL0fJAG9iHSwRNvMEZ4M0VQ=";
> -    };
> -  });
> +  unstable = self.stable;

i'd prefer not to remove it but if it is wanted then this should be turned in to a throw alias that explains why it has been removed
