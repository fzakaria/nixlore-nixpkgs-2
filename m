From: "natsukium" <natsukium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] python3Packages.dagger-io: init at 0.6.1
Date: Mon, 21 Aug 2023 08:50:35 +0000
Message-ID: <236916.rc1299814899@nixpkgs.nixlore.dev>
In-Reply-To: <236916.patch.6096314f9cab@nixpkgs.nixlore.dev>
References: <236916@nixpkgs.nixlore.dev> <236916.patch.6096314f9cab@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/236916#discussion_r1299814899
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/dagger-io/default.nix b/pkgs/development/python-modules/dagger-io/default.nix
> @@ -0,0 +1,60 @@
> [...]
> +  disabled = pythonOlder "3.10";
> +
> +  src = fetchFromGitHub {
> +    owner = "dagger";
> +    repo = "dagger";
> +    rev = "v${version}";
> +    hash = "sha256-9QQ6aDCkTWNq5KOSGF6FH6UQrOYa51ctW3CMcGrCJAQ=";
> +  } + "/sdk/python";

```suggestion
  inherit (dagger) src;
  
  sourceRoot = "source/sdk/python";
```
It seems there is already `dagger` in nixpkgs.
How about using its src?
