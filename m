From: "ShamrockLee" <ShamrockLee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] maid: init at 0.10
Date: Mon, 27 Nov 2023 17:58:26 +0000
Message-ID: <254337.rc1406546704@nixpkgs.nixlore.dev>
In-Reply-To: <254337.r1751033157@nixpkgs.nixlore.dev>
References: <254337@nixpkgs.nixlore.dev> <254337.r1751033157@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/254337#discussion_r1406546704
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ma/maid/package.nix b/pkgs/by-name/ma/maid/package.nix
> @@ -0,0 +1,20 @@
> [...]
> +
> +bundlerApp {
> +  pname = "maid";
> +  gemdir = ./.;
> +  exes = [ "maid" ];
> +
> +  passthru.updateScript = bundlerUpdateScript "maid";
> +

It would be great to include a bin functionality test in `passthru.tests`, so that the functionality of this tool can be tested automatically inside the CI. This would make version bumping easier.
