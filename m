From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] polaris: init at 0.13.5
Date: Wed, 06 Jul 2022 01:08:53 +0000
Message-ID: <178052.rc914318716@nixpkgs.nixlore.dev>
In-Reply-To: <178052.rc905710086@nixpkgs.nixlore.dev>
References: <178052@nixpkgs.nixlore.dev> <178052.rc905710086@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/178052#discussion_r914318716
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/polaris/default.nix b/pkgs/servers/polaris/default.nix
> @@ -0,0 +1,60 @@
> [...]
> +
> +  cargoLock = {
> +    lockFile = ./Cargo.lock;
> +  };
> +
> +  postPatch = ''
> +    cp ${./Cargo.lock} Cargo.lock
> +  '';

I did also learn about`cargoPatches`, but I decided not to use it as the instability of lock files will likely require us to update the patch each version bump.
