From: "samueltardieu" <samueltardieu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] add pkg/moon-phases
Date: Wed, 04 Oct 2023 17:17:39 +0000
Message-ID: <259030.rc1346215446@nixpkgs.nixlore.dev>
In-Reply-To: <259030.patch.ca67310c17cc@nixpkgs.nixlore.dev>
References: <259030@nixpkgs.nixlore.dev> <259030.patch.ca67310c17cc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/259030#discussion_r1346215446
X-GitHub-Login: samueltardieu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/moon-phases/default.nix b/pkgs/tools/misc/moon-phases/default.nix
> @@ -0,0 +1,22 @@
> [...]
> +  version = "0.3.3";
> +
> +  src = fetchFromGitHub {
> +    owner = "mirrorwitch";
> +    repo = "moon-phases";
> +    rev = "v0.3.3";
> +    hash = "sha256-WeIElPuTLKaR2A64W1I7ITMsdEkin2bOYQl9KDtNmBI=";
> +  };

Since this crate is released on https://crates.io/crates/moon-phases, you should retrieve it from there using `fetchCrate`:

```nix
  src = fetchCrate {
    inherit pname version;
    hash = "…";
  };
```
