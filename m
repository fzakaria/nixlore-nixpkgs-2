From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Add --rev to update-source-version, add a generic unstable updater
Date: Mon, 19 Oct 2020 21:09:34 +0000
Message-ID: <101083.rc508063825@nixpkgs.nixlore.dev>
In-Reply-To: <101083.patch.3f20319cd19c@nixpkgs.nixlore.dev>
References: <101083@nixpkgs.nixlore.dev> <101083.patch.3f20319cd19c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/101083#discussion_r508063825
X-GitHub-Login: jtojnar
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

Relevant: https://github.com/NixOS/nixpkgs/pull/100833
