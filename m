From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] rpcs3: 0.0.16-12235-a4f4b81e6 -> 0.0.19-12975-37383f421
Date: Sun, 24 Oct 2021 14:07:32 +0000
Message-ID: <141296.rc735124188@nixpkgs.nixlore.dev>
In-Reply-To: <141296.patch.659e4b7457a7@nixpkgs.nixlore.dev>
References: <141296@nixpkgs.nixlore.dev> <141296.patch.659e4b7457a7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/141296#discussion_r735124188
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/misc/emulators/rpcs3/update.sh b/pkgs/misc/emulators/rpcs3/update.sh
> @@ -0,0 +1,34 @@
> [...]
> +sed -i -E \
> +    -e "s/majorVersion\s+.+$/majorVersion = \"${RPCS3_MAJORVER}\";/g" \
> +    -e "s/gitVersion\s+.+$/gitVersion = \"${RPCS3_GITVER}\";/g" \
> +    -e "s/rev\s*=\s*\"[a-z0-9]+\";$/rev = \"${RPCS3_COMMIT}\";/g" \
> +    -e "s/sha256\s*=\s*\"[a-z0-9]+\";$/sha256 = \"${RPCS3_SHA256}\";/g" \
> +    "$ROOT/default.nix"
> +
> +rm -rf "$TMPDIR"

This should be in a TRAP.
