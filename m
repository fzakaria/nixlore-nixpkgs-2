From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Introduce mkBinaryCache function
Date: Tue, 04 Oct 2022 11:23:03 +0000
Message-ID: <194345.rc986744775@nixpkgs.nixlore.dev>
In-Reply-To: <194345.r1129729099@nixpkgs.nixlore.dev>
References: <194345@nixpkgs.nixlore.dev> <194345.r1129729099@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/194345#discussion_r986744775
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/binary-cache.nix b/pkgs/build-support/binary-cache.nix
> @@ -0,0 +1,77 @@
> [...]
> +    import subprocess
> +
> +    with open(".attrs.json", "r") as f:
> +      closures = json.load(f)["closure"]
> +
> +    os.chdir(os.environ["out"])
> +
> +    nixPrefix = "/nix/store" # TODO: general Nix prefix

This should be `getenv("NIX_STORE")` since it runs inside of a derivation.  Nix will set that environment variable for you.
