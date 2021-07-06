From: "centromere" <centromere@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] lightwalletd: init at 0.4.7
Date: Tue, 06 Jul 2021 02:20:22 +0000
Message-ID: <129351.rc664192855@nixpkgs.nixlore.dev>
In-Reply-To: <129351.rc664162899@nixpkgs.nixlore.dev>
References: <129351@nixpkgs.nixlore.dev> <129351.rc664162899@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/129351#discussion_r664192855
X-GitHub-Login: centromere
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/blockchains/lightwalletd/default.nix b/pkgs/applications/blockchains/lightwalletd/default.nix
> @@ -0,0 +1,37 @@
> [...]
> +  };
> +
> +  vendorSha256 = null;
> +
> +  ldflags = [
> +    "-s" "-w"
> +    "-X github.com/zcash/lightwalletd/common.Version=v${version}"
> +    "-X github.com/zcash/lightwalletd/common.GitCommit=a4cc08b89eddd88befc36931422c53e4d4190185"

That's why I originally set `rev` to the commit hash, as that would enable auto-updating. I can set `GitCommit` to the version string for now and deal with it later if someone complains.
