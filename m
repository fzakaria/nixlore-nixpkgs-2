From: "ashkitten" <ashkitten@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] helix: init at 0.3.0
Date: Sat, 19 Jun 2021 20:44:52 +0000
Message-ID: <126208.rc654838341@nixpkgs.nixlore.dev>
In-Reply-To: <126208.rc648745616@nixpkgs.nixlore.dev>
References: <126208@nixpkgs.nixlore.dev> <126208.rc648745616@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/126208#discussion_r654838341
X-GitHub-Login: ashkitten
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/helix/default.nix b/pkgs/applications/editors/helix/default.nix
> @@ -0,0 +1,25 @@
> [...]
> +    repo = pname;
> +    rev = "v${version}";
> +    fetchSubmodules = true;
> +    sha256 = "sha256-XyXlzm+fJyW+wg7XRealIvse+eO5AZw/6qprkq9ORV0=";
> +  };
> +
> +  cargoSha256 = "sha256-Gm5ZEFATsHyzL/yVrXZb/neGcTdrSq55rfma4pxM2XA=";
> +

the problem here is we're running checks on a release binary which doesn't enable debug assertions, so the tests that are expected to panic never do. i'm not sure it's feasible for nix to build the binary twice just for tests, so we need to either enable debug assertions via `RUSTFLAGS` or disable checks.
