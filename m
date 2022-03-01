From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] invidious: unstable-2021-11-08 -> unstable-2022-03-16
Date: Tue, 01 Mar 2022 20:30:12 +0000
Message-ID: <150898.rc817117371@nixpkgs.nixlore.dev>
In-Reply-To: <150898.patch.a4811f1fa3bb@nixpkgs.nixlore.dev>
References: <150898@nixpkgs.nixlore.dev> <150898.patch.a4811f1fa3bb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/150898#discussion_r817117371
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/invidious/update.sh b/pkgs/servers/invidious/update.sh
> @@ -0,0 +1,99 @@
> [...]
> +    if [ "$lsquic_old_version" != "$lsquic_new_version" ]; then
> +        info "Updating lsquic to $lsquic_new_version..."
> +        nix-update -f "$tmp" --version "$lsquic_new_version" lsquic
> +        if git diff-index --quiet HEAD -- 'lsquic.nix'; then
> +            info "lsquic is up-to-date."
> +        else
> +            boringssl_new_version=$(curl -LSsf "https://github.com/litespeedtech/lsquic/raw/v${lsquic_new_version}/README.md" \
> +                | grep -Pom1 '(?<=^git checkout ).*')

Oh my, this is really hacky, but it [does appear](https://github.com/litespeedtech/lsquic/pull/346/files) to be how upstream updates their version. We should definitely report this upstream though, that's not good and should be fixed
