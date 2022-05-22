From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] stash: init at 0.15.0
Date: Sun, 22 May 2022 22:46:17 +0000
Message-ID: <173799.rc878936323@nixpkgs.nixlore.dev>
In-Reply-To: <173799.rc878748441@nixpkgs.nixlore.dev>
References: <173799@nixpkgs.nixlore.dev> <173799.rc878748441@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/173799#discussion_r878936323
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/stash/default.nix b/pkgs/servers/stash/default.nix
> @@ -0,0 +1,81 @@
> [...]
> +
> +  name = "stash-${version}";
> +
> +  executable = fetchurl {
> +    inherit (plat) sha256;
> +    url = "https://github.com/stashapp/stash/releases/download/v${version}/stash-${plat.name}";
> +    executable = true;
> +  };

This might be okay for high-profile packages, here I think it just creates overhead. We can just replace the implementation with a source build, when someone comes up with one.
