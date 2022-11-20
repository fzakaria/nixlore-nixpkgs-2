From: "pbar1" <pbar1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] sapling: init at 0.1.20221118-210929-cfbb68aa
Date: Sun, 20 Nov 2022 06:37:04 +0000
Message-ID: <201798.rc1027233981@nixpkgs.nixlore.dev>
In-Reply-To: <201798.rc1027231539@nixpkgs.nixlore.dev>
References: <201798@nixpkgs.nixlore.dev> <201798.rc1027231539@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/201798#discussion_r1027233981
X-GitHub-Login: pbar1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/version-management/sapling/default.nix b/pkgs/applications/version-management/sapling/default.nix
> @@ -0,0 +1,166 @@
> [...]
> +    hash = "sha256-IzbUaFrsSMojhsbpnRj1XLkhO9V2zYdmmZls4mtZquw=";
> +  };
> +
> +  sourceRoot = "source/eden/scm";
> +
> +  # Upstream does not commit Cargo.lock, which buildRustPackage needs.
> +  # postPatch is needed because lockFileContents doesn't copy the lockfile
> +  # to src.

> There is no crate by chance so we can avoid vendoring the cargo.lock?

I haven't been able to avoid needing `Cargo.lock`; it seems to be needed for fetchCargoTarball.
