From: "nickgerace" <nickgerace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] reindeer: init at unstable-2023-05-18
Date: Thu, 18 May 2023 19:54:47 +0000
Message-ID: <232699.rc1198246907@nixpkgs.nixlore.dev>
In-Reply-To: <232699.patch.faf9b69f8dd4@nixpkgs.nixlore.dev>
References: <232699@nixpkgs.nixlore.dev> <232699.patch.faf9b69f8dd4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/232699#discussion_r1198246907
X-GitHub-Login: nickgerace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/reindeer/default.nix b/pkgs/development/tools/reindeer/default.nix
> @@ -0,0 +1,51 @@
> [...]
> +    {
> +      description = "Reindeer is a tool which takes Rust Cargo dependencies and generates Buck build rules";
> +      homepage = "https://github.com/facebookincubator/reindeer";
> +      license = with licenses; [ mit ];
> +      maintainers = with maintainers; [ nickgerace ];
> +    };
> +
> +  passthru.updateScript = nix-update-script { };

@figsoda thanks for your help on the [other PR](https://github.com/NixOS/nixpkgs/pull/232471)! I navigated to `update.nix` and other examples to try to find how to use this since [there are not docs for this yet](https://github.com/NixOS/nixpkgs/issues/216321). I believe that I might need to do more here, but am unsure. I'd like the package to auto update the following attributes...

- `version` (update to `unstable-YYYY-MM-DD`)
- `src.rev` (update to latest commit sha on `main` for the source repo)
- `src.sha256` (update accordingly, based on `src.rev`)

...and then `Cargo.lock` needs to be regenerated. I did [something similar in my `buck2` branch here](https://github.com/nickgerace/nixpkgs/blob/48feccd207c4c58a91ebdeafbfff402210c9f092/pkgs/development/tools/build-managers/buck2/update.sh#L23-L31), but that uses the `update.sh` pattern.

Does this require any further configuration? My guess is "yes", but I'm still looking.
