From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] directoryListingUpdater: init; enlightenment.enlightenment: add update script
Date: Fri, 23 Sep 2022 14:47:06 +0000
Message-ID: <191369.rc978755088@nixpkgs.nixlore.dev>
In-Reply-To: <191369.rc978703959@nixpkgs.nixlore.dev>
References: <191369@nixpkgs.nixlore.dev> <191369.rc978703959@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/191369#discussion_r978755088
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/common-updater/scripts/list-archive-versions b/pkgs/common-updater/scripts/list-archive-versions
> @@ -0,0 +1,50 @@
> [...]
> +    pname="$UPDATE_NIX_ATTR_PATH"
> +fi
> +
> +set +x
> +
> +# print a debugging message
> +if [[ -n "$file" ]]; then
> +    echo "# Listing versions for '$pname' at $archive" >> $file

I usually just run `nix-shell maintainers/scripts/update.nix --arg predicate '(path: pkg: pkg.updateScript.name or null == "gnome-update-script")' --argstr keep-going true --argstr commit true` and then drop the irrelevant commits in interactive rebase.
