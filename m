From: "smancill" <smancill@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] dino: add tests
Date: Sun, 14 Aug 2022 02:06:43 +0000
Message-ID: <185173.rc945217719@nixpkgs.nixlore.dev>
In-Reply-To: <185173.patch.301f549df961@nixpkgs.nixlore.dev>
References: <185173@nixpkgs.nixlore.dev> <185173.patch.301f549df961@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/185173#discussion_r945217719
X-GitHub-Login: smancill
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/instant-messengers/dino/default.nix b/pkgs/applications/networking/instant-messengers/dino/default.nix
> @@ -73,6 +73,26 @@ stdenv.mkDerivation rec {
> [...]
> +  if [ $TEST1 != 0 ] || [ $TEST2 != 0 ]; then
> +    echo "tests failed"
> +    exit 1;
> +  else
> +    echo "tests succeeded"
> +  fi
> +  echo "================= /Running built tests ================="
> +  '';

Please indent the multiline string, and add the missing `runHook preCheck` and `runHook postCheck` to the overridden phase.
