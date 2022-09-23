From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] directoryListingUpdater: init; enlightenment.enlightenment: add update script
Date: Fri, 23 Sep 2022 14:05:17 +0000
Message-ID: <191369.rc978712364@nixpkgs.nixlore.dev>
In-Reply-To: <191369@nixpkgs.nixlore.dev>
References: <191369@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/191369#discussion_r978712364
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/common-updater/scripts/list-archive-versions b/pkgs/common-updater/scripts/list-archive-versions
> @@ -0,0 +1,50 @@
> [...]
> +# print a debugging message
> +if [[ -n "$file" ]]; then
> +    echo "# Listing versions for '$pname' at $archive" >> $file
> +fi
> +
> +# print available versions
> +tags=$(curl -sS "$archive/")
> +tags=$(echo "$tags" | sed -rne "s,^.*<a href=\"$pname-([0-9.]+)\\.[^0-9].*\">.*,\\1,p")

This appears to be overly restrictive, e.g. it skips pre-release versions like [enlightenment-0.18.0-rc1.tar.bz2](https://download.enlightenment.org/rel/apps/enlightenment/enlightenment-0.18.0-rc1.tar.bz2).
