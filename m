From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] ocamlPackages: recurse into all ocamlPackages sets
Date: Thu, 18 Mar 2021 18:08:55 +0000
Message-ID: <115246.c802173582@nixpkgs.nixlore.dev>
In-Reply-To: <115246@nixpkgs.nixlore.dev>
References: <115246@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/115246#issuecomment-802173582
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've implemented @vbgl's suggestion in b1db382, setting `hydraPlatforms = []` for most packages. I realized though that this is not really great: We need to keep the `whitelist` updated and in sync with packages from non-standard sets exposed in `all-packages.nix` or even other packages depend on (I suspect hydra bails out building a package if _any_ package has `hydraPlatforms = []`, maybe someone can confirm that).

The rebuild count of ofborg for this is inaccurate now as it doesn't take `hydraPlatforms` into account.
