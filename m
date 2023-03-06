From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] treewide: use outputDoc = "devdoc" instead of moveToOutput
Date: Mon, 06 Mar 2023 13:17:11 +0000
Message-ID: <187042.rc1126401746@nixpkgs.nixlore.dev>
In-Reply-To: <187042.patch.7a0ec7138a92@nixpkgs.nixlore.dev>
References: <187042@nixpkgs.nixlore.dev> <187042.patch.7a0ec7138a92@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/187042#discussion_r1126401746
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/setup-hooks/multiple-outputs.sh b/pkgs/build-support/setup-hooks/multiple-outputs.sh
> @@ -154,6 +154,16 @@ _multioutDocs() {
> [...]
>      moveToOutput share/doc "${!outputDoc}"
> +
> +    # move gi-docgen docs to devdoc
> +    for output in $(getAllOutputNames); do
> +        if [ -d "${!output}/share/doc" ]; then
> +            while IFS= read -r -d '' dir; do
> +                moveToOutput "share/doc/$(basename "$dir")" "${!outputDevdoc}"
> +            done <  <(find "${!output}/share/doc" -type f -name "*devhelp*" -exec dirname "{}" \;)

This does not seem to print `NUL` delimited paths as expected by `read -d ''`.
