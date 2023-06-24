From: "mdarocha" <mdarocha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] dotnet: misc fixes
Date: Sat, 24 Jun 2023 18:21:34 +0000
Message-ID: <239622.rc1240913577@nixpkgs.nixlore.dev>
In-Reply-To: <239622.patch.ee8ba995a746@nixpkgs.nixlore.dev>
References: <239622@nixpkgs.nixlore.dev> <239622.patch.ee8ba995a746@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/239622#discussion_r1240913577
X-GitHub-Login: mdarocha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/version-management/git-credential-manager/update.sh b/pkgs/applications/version-management/git-credential-manager/update.sh
> @@ -20,5 +20,4 @@ hash="$(nix-prefetch ./.)"
>  sed -i -Ee "s/hash = \"sha256-[A-Za-z0-9=]{44}\"/hash = \"${hash}\"/" default.nix
>  
>  
> -nugetDeps="$(realpath ./deps.nix)"
> -$(nix-build ../../../.. -A git-credential-manager.fetch-deps --no-out-link) "$nugetDeps"
> +$(nix-build ../../../.. -A git-credential-manager.fetch-deps --no-out-link)

I seem to recall some documentation (I think it was in ryantm-bot?) that update scripts should assume they are executed from the root of nixpkgs. Maybe update this script to reflect that?

Also the top-level `nix-shell` statement in this script should set `-I nixpkgs=./.`, so that the currently checked out nixpkgs is used instead of the user's one, for reproducibility
