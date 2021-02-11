From: "06kellyjac" <06kellyjac@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tektoncd-cli: cleanup
Date: Thu, 11 Feb 2021 16:37:58 +0000
Message-ID: <112755.rc574650594@nixpkgs.nixlore.dev>
In-Reply-To: <112755.rc574619941@nixpkgs.nixlore.dev>
References: <112755@nixpkgs.nixlore.dev> <112755.rc574619941@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/112755#discussion_r574650594
X-GitHub-Login: 06kellyjac
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/cluster/tektoncd-cli/default.nix b/pkgs/applications/networking/cluster/tektoncd-cli/default.nix
> @@ -13,35 +13,43 @@ buildGoModule rec {
> [...]
> -    mkdir -p "$out/share/man/man1"
> -    cp docs/man/man1/* "$out/share/man/man1"
> +  preCheck = ''
> +    sed -i "s/dev/${version}/" pkg/cmd/version/testdata/TestGetVersions-*.golden
> +  '';
> +
> +  postInstall = ''
> +    install -D -m 644 docs/man/man1/* -t $out/man/man1

Just tweaking before pushing
