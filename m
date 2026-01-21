From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] treewide: use outputDoc = "devdoc" instead of moveToOutput
Date: Wed, 21 Jan 2026 14:04:11 +0000
Message-ID: <187042.rc2712719815@nixpkgs.nixlore.dev>
In-Reply-To: <187042.patch.7a0ec7138a92@nixpkgs.nixlore.dev>
References: <187042@nixpkgs.nixlore.dev> <187042.patch.7a0ec7138a92@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/187042#discussion_r2712719815
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/setup-hooks/multiple-outputs.sh b/pkgs/build-support/setup-hooks/multiple-outputs.sh
> @@ -154,6 +154,17 @@ _multioutDocs() {
> [...]
> +
> +    # Move gi-docgen-generated Devhelp docs to devdoc.
> +    for output in $(getAllOutputNames); do
> +        if [ -d "${!output}/share/doc" ]; then
> +            while IFS= read -r -d $'\0' path; do
> +                local dirpath="$(dirname "$path")"
> +                moveToOutput "${dirpath#"${!output}/"}" "''${!outputDevdoc}"
> +            done <  <(find "${!output}/share/doc" -type f -name "*devhelp*" -print0)

Small readability change:
```suggestion
                moveToOutput "${dirpath#"${!output}/"}" "${!outputDevdoc}"
            done <  <(find "${!output}/share/doc" -type f -name "*devhelp*" -print0)
```
Prefixing `$` with `''` is needed only inside Nix strings, but not here. Other then that, this condition seems pretty good. Here's how I verified it makes sense:
```sh
nix-locate devhelp | while read attr size flag pth; do
  if ! [[ "$attr" =~ ".devhelp$" ]] && ! [[ "$attr" =~ ".devdoc$" ]] && [[ "$pth" =~ "share/doc" ]]; then
    echo "$attr" "$pth"
  fi
done
```
And got:
```
linux-doc.out /nix/store/0yvhh6nd088jjpdbnm443npr7q6f3bf3-linux-kernel-latest-htmldocs-6.17.2/share/doc/linux-doc/__pycache__/nix/store/5vi1fr0pkknbgv3vxqlf2vnf58krwyfq-python3.13-sphinxcontrib-devhelp-2.0.0/lib/python3.13/site-packages/sphinxcontrib/devhelp
linux-doc.out /nix/store/0yvhh6nd088jjpdbnm443npr7q6f3bf3-linux-kernel-latest-htmldocs-6.17.2/share/doc/linux-doc/__pycache__/nix/store/5vi1fr0pkknbgv3vxqlf2vnf58krwyfq-python3.13-sphinxcontrib-devhelp-2.0.0
libipuz.out /nix/store/8v1a3xhxqzszd4rf16r7jv839y1vada9-libipuz-0.5.2/share/doc/libipuz-1.0/libipuz-1.0.devhelp2
libglycin.out /nix/store/sgbh6ca4x4w2pgwlr9ibgzh7f0kwqh7i-libglycin-1.2.3/share/doc/libglycin-1/libglycin-1.devhelp2
libglycin.out /nix/store/sgbh6ca4x4w2pgwlr9ibgzh7f0kwqh7i-libglycin-1.2.3/share/doc/libglycin-gtk4-1/libglycin-gtk4-1.devhelp2
```
Which seems OK to me. The loop above will do nothing to `libglycin` and `libipuz` thanks to usage of `"${!outputDevdoc}"`.
