From: "toonn" <toonn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] make-darwin-bundle: Use actual bin output
Date: Fri, 11 Mar 2022 17:45:47 +0000
Message-ID: <163558.rc824939234@nixpkgs.nixlore.dev>
In-Reply-To: <163558.rc824938025@nixpkgs.nixlore.dev>
References: <163558@nixpkgs.nixlore.dev> <163558.rc824938025@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/163558#discussion_r824939234
X-GitHub-Login: toonn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/setup-hooks/desktop-to-darwin-bundle.sh b/pkgs/build-support/setup-hooks/desktop-to-darwin-bundle.sh
> @@ -150,16 +150,16 @@ convertDesktopFile() {
>      local -r file=$1
>      local -r sharePath=$(dirname "$(dirname "$file")")
>      local -r name=$(getDesktopParam "${file}" "^Name")
> -    local -r exec=$(getDesktopParam "${file}" "Exec")
> +    local -r exec=$(getDesktopParam "${file}" "Exec" | sed -e 's/ %[fFuU]$//')

It's in the commit message:
> The "Exec" key in desktop items sometimes has one of the `%f`, `%F`,
`%u` and `%U` suffixes, which specify whether the command takes a file,
multiple files or a generalized URL or URLs. Darwin application bundles
do no understand this syntax so we do the next best thing, which is
simply dropping it.
