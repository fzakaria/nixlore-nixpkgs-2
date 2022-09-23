From: "romildo" <romildo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] directoryListingUpdater: init; enlightenment.enlightenment: add update script
Date: Fri, 23 Sep 2022 14:49:57 +0000
Message-ID: <191369.rc978758221@nixpkgs.nixlore.dev>
In-Reply-To: <191369.rc978712364@nixpkgs.nixlore.dev>
References: <191369@nixpkgs.nixlore.dev> <191369.rc978712364@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/191369#discussion_r978758221
X-GitHub-Login: romildo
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

We can try to provide a more general regex to match the version. But it may not be get one that matches most version formats. Any suggestion for a better regex?
