From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nix-monitored: init + nixos module
Date: Sun, 25 Dec 2022 18:58:15 +0000
Message-ID: <207108.rc1056987831@nixpkgs.nixlore.dev>
In-Reply-To: <207108.patch.b78d0ea9084f@nixpkgs.nixlore.dev>
References: <207108@nixpkgs.nixlore.dev> <207108.patch.b78d0ea9084f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/207108#discussion_r1056987831
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/nix/nix-monitored/default.nix b/pkgs/tools/nix/nix-monitored/default.nix
> @@ -0,0 +1,51 @@
> [...]
> +  src = fetchFromGitHub {
> +    owner = "ners";
> +    repo = "nix-monitored";
> +    rev = "29a7741768aabb1a9934f2dba6bd50918c78b33b";
> +    hash = "sha256-LhRefSAtUrEPkc/4P7BEU2jeJQ4tD+wp+UKTe0N1EF0=";
> +  };
> +  makeFlags = [ "BIN=nix" "BINDIR=$(out)/bin" "NIXPATH=${lib.makeBinPath [ nix nix-output-monitor ]}" ];
> +  postInstall = ''

```suggestion
  };

  makeFlags = [
    "BIN=nix"
    "BINDIR=$(out)/bin"
    "NIXPATH=${lib.makeBinPath [ nix nix-output-monitor ]}"
  ];

  postInstall = ''
```
