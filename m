From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] treewide: use outputDoc = "devdoc" instead of moveToOutput
Date: Mon, 06 Mar 2023 14:00:15 +0000
Message-ID: <187042.rc1126458987@nixpkgs.nixlore.dev>
In-Reply-To: <187042.rc1126404479@nixpkgs.nixlore.dev>
References: <187042@nixpkgs.nixlore.dev> <187042.rc1126404479@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/187042#discussion_r1126458987
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/setup-hooks/multiple-outputs.sh b/pkgs/build-support/setup-hooks/multiple-outputs.sh
> @@ -154,6 +154,16 @@ _multioutDocs() {
> [...]
>      moveToOutput share/info "${!outputInfo}"
>      moveToOutput share/doc "${!outputDoc}"
> +
> +    # move gi-docgen docs to devdoc
> +    for output in $(getAllOutputNames); do
> +        if [ -d "${!output}/share/doc" ]; then
> +            while IFS= read -r -d '' dir; do
> +                moveToOutput "share/doc/$(basename "$dir")" "${!outputDevdoc}"

so something like this then

```sh
$ export output="/nix/store/something"
$ export dir="/nix/store/something/share/doc/ok"
$ dirname "${dir#"$output/"}"
share/doc
