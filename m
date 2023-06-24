From: "corngood" <corngood@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] dotnet: misc fixes
Date: Sat, 24 Jun 2023 18:48:59 +0000
Message-ID: <239622.rc1240917681@nixpkgs.nixlore.dev>
In-Reply-To: <239622.rc1240913577@nixpkgs.nixlore.dev>
References: <239622@nixpkgs.nixlore.dev> <239622.rc1240913577@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/239622#discussion_r1240917681
X-GitHub-Login: corngood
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

That's reasonable, but not really related to this change.  I'm just removing all the explicit deps.nix paths.
