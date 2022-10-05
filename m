From: "thomasjm" <thomasjm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Introduce mkBinaryCache function
Date: Wed, 05 Oct 2022 01:33:05 +0000
Message-ID: <194345.rc987457951@nixpkgs.nixlore.dev>
In-Reply-To: <194345.rc986744775@nixpkgs.nixlore.dev>
References: <194345@nixpkgs.nixlore.dev> <194345.rc986744775@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/194345#discussion_r987457951
X-GitHub-Login: thomasjm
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

Done
