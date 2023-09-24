From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qq: add update script
Date: Sun, 24 Sep 2023 15:25:07 +0000
Message-ID: <245211.rc1335203667@nixpkgs.nixlore.dev>
In-Reply-To: <245211.patch.e286ed3aed97@nixpkgs.nixlore.dev>
References: <245211@nixpkgs.nixlore.dev> <245211.patch.e286ed3aed97@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/245211#discussion_r1335203667
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/instant-messengers/qq/update.sh b/pkgs/applications/networking/instant-messengers/qq/update.sh
> @@ -0,0 +1,46 @@
> [...]
> +
> +sed -i -E -e "/_amd64.deb\";$/{N
> +s#hash = \".*\"#hash = \"$amd64_hash\"#
> +}" default.nix
> +
> +sed -i -E -e "/_arm64.deb\";$/{N
> +s#hash = \".*\"#hash = \"$arm64_hash\"#
> +}" default.nix

While well written, i'd say it be much more robust to dump these values into a json or separate nix file which is then loaded/imported into the derivation
