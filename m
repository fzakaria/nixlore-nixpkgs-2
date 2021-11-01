From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] rpcs3: 0.0.16-12235-a4f4b81e6 -> 0.0.19-12975-37383f421
Date: Mon, 01 Nov 2021 14:52:32 +0000
Message-ID: <141296.rc740274355@nixpkgs.nixlore.dev>
In-Reply-To: <141296.rc735124110@nixpkgs.nixlore.dev>
References: <141296@nixpkgs.nixlore.dev> <141296.rc735124110@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/141296#discussion_r740274355
X-GitHub-Login: SuperSandro2000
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

> What's the actual problem with not using the GitHub API? Is it the double-clone?

Yeah, cloning the entire repo is probably much slower than just grabbing a tarball and the extra complexity could be avoided which avoids potential bugs which might be hard to reproduce and debug.
