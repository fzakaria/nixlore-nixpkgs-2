From: "marsam" <marsam@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Add cargo-c and a C-API for rav1e
Date: Fri, 19 Jun 2020 14:12:04 +0000
Message-ID: <91050.rc442863934@nixpkgs.nixlore.dev>
In-Reply-To: <91050.rc442371134@nixpkgs.nixlore.dev>
References: <91050@nixpkgs.nixlore.dev> <91050.rc442371134@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/91050#discussion_r442863934
X-GitHub-Login: marsam
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/rust/cargo-c/default.nix b/pkgs/development/tools/rust/cargo-c/default.nix
> @@ -0,0 +1,48 @@
> [...]
> +    };
> +
> +    installPhase = ''
> +      mkdir -p $out
> +      cp -R ./* $out/
> +      cp ${cargoLock} $out/Cargo.lock
> +    '';
> +  };

yes please, there are a few packages which abuse `cargoPatches` because of this e.g. https://github.com/NixOS/nixpkgs/blob/c87f619edd88c8f88134aaa821f1da73794b766f/pkgs/tools/package-management/cargo-update/0001-Generate-lockfile-for-cargo-update-v3.0.0.patch
