From: "fgaz" <fgaz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Add --rev to update-source-version, add a generic unstable updater
Date: Tue, 20 Oct 2020 08:05:28 +0000
Message-ID: <101083.rc508292553@nixpkgs.nixlore.dev>
In-Reply-To: <101083.rc508063825@nixpkgs.nixlore.dev>
References: <101083@nixpkgs.nixlore.dev> <101083.rc508063825@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/101083#discussion_r508292553
X-GitHub-Login: fgaz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/common-updater/unstable-updater.nix b/pkgs/common-updater/unstable-updater.nix
> @@ -0,0 +1,34 @@
> [...]
> +    commit_date="$(${git}/bin/git show -s --pretty='format:%cs')"
> +    commit_sha="$(${git}/bin/git show -s --pretty='format:%H')"
> +    popd
> +    ${coreutils}/bin/rm -rf "$tmpdir"
> +
> +    # update the nix expression
> +    ${common-updater-scripts}/bin/update-source-version "$attr_path" \
> +      "unstable-$commit_date" \

Not sure whether to leave it as is until #100833 is in, or to make it configurable by taking a `makeVersionString` function as an argument (with default `date → "unstable-$date"`)
