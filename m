From: "vs49688" <vs49688@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] rpcs3: 0.0.16-12235-a4f4b81e6 -> 0.0.19-12975-37383f421
Date: Mon, 25 Oct 2021 00:05:48 +0000
Message-ID: <141296.rc735191393@nixpkgs.nixlore.dev>
In-Reply-To: <141296.rc735124110@nixpkgs.nixlore.dev>
References: <141296@nixpkgs.nixlore.dev> <141296.rc735124110@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/141296#discussion_r735191393
X-GitHub-Login: vs49688
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/misc/emulators/rpcs3/update.sh b/pkgs/misc/emulators/rpcs3/update.sh
> @@ -0,0 +1,34 @@
> [...]
> +    echo "ERROR: Not in the rpcs3 folder"
> +    exit 1
> +fi
> +
> +export TMPDIR=$(mktemp -d)
> +cd "$TMPDIR"
> +
> +# Can't use the GH API because rate limits, do it from the actual repo.

The count is needed to use the same format that upstream does, I'd prefer not to change this if possible:

https://github.com/RPCS3/rpcs3/blob/5e436984a2b5753ad340d2c97462bf3be6e86237/rpcs3/git-version.cmake#L31


What's the actual problem with not using the GitHub API? Is it the double-clone? The biggest parts of the clone is are the submodules, and they're not needed for getting the version info, so the effect of an extra clone of the base repo is negligible.
