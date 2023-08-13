From: "liyangau" <liyangau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] deck: add updateScript
Date: Sun, 13 Aug 2023 11:07:43 +0000
Message-ID: <248533.rc1292757450@nixpkgs.nixlore.dev>
In-Reply-To: <248533.rc1292711548@nixpkgs.nixlore.dev>
References: <248533@nixpkgs.nixlore.dev> <248533.rc1292711548@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/248533#discussion_r1292757450
X-GitHub-Login: liyangau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/deck/update.sh b/pkgs/applications/networking/deck/update.sh
> @@ -0,0 +1,20 @@
> [...]
> +fi
> +
> +CURRENT_HASH=$(sed -nE 's/\s*short_hash = "(.*)".*/\1/p' ./default.nix)
> +NEW_HASH=$(curl -s https://api.github.com/repos/kong/deck/tags | jq -rc '.[] | select(.name=="$DECK_LATEST_VERSION")|.commit.sha' | head -c 7 -)
> +
> +sed -i "s|$CURRENT_HASH|$NEW_HASH|" "./default.nix"
> +
> +update-source-version deck "${DECK_LATEST_VERSION//v/}"

This should be fixed now. 

Can you please tell me how you run the test?

I used `nix-shell maintainers/scripts/update.nix --argstr maintainer liyangau` to test but it did not catch this error.
