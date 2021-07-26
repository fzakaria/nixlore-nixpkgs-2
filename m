From: "NKJe" <NKJe@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rsmixer: init at 0.5.5
Date: Mon, 26 Jul 2021 07:25:01 +0000
Message-ID: <131520.rc676355100@nixpkgs.nixlore.dev>
In-Reply-To: <131520.rc676215739@nixpkgs.nixlore.dev>
References: <131520@nixpkgs.nixlore.dev> <131520.rc676215739@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/131520#discussion_r676355100
X-GitHub-Login: NKJe
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/rsmixer/default.nix b/pkgs/applications/audio/rsmixer/default.nix
> @@ -0,0 +1,35 @@
> [...]
> +    owner = "jantap";
> +    repo = pname;
> +    rev = "v${version}";
> +    sha256 = "HvmX3GCMExkQ74OGiYsDlsNfJk+i258A5seNy3e+wCw=";
> +  };
> +
> +  cargoLock.lockFile = "${src}/Cargo.lock";
> +

I don't believe this is the case. I tried to build the package without it, however it failed. I can change this to a cargoSha256. I think that the checks are failing because they do not fetch the src, and thus the lockFile is unavailable. That said, I don't see an obvious issue in setting the lockFile to the upstream lock.
