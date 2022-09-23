From: "romildo" <romildo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] directoryListingUpdater: init; enlightenment.enlightenment: add update script
Date: Fri, 23 Sep 2022 14:43:12 +0000
Message-ID: <191369.rc978751235@nixpkgs.nixlore.dev>
In-Reply-To: <191369.rc978703959@nixpkgs.nixlore.dev>
References: <191369@nixpkgs.nixlore.dev> <191369.rc978703959@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/191369#discussion_r978751235
X-GitHub-Login: romildo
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

It also prints to this file `git add` and `git commit` commands.

Normally I update packages with a command like the following:
``` console
$ nix-shell maintainers/scripts/update.nix --argstr path xfce
```
which prints to the file `update-git-commits.txt`. General information (as the above), as well as git add and commit commands are print in it. Usually I source this file in order to commit the changes if I think the updates are all right.

Because of that I would keep printing like this. Unless there is another good way of getting the git commands.
