From: "06kellyjac" <06kellyjac@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tektoncd-cli: cleanup
Date: Fri, 12 Feb 2021 13:42:58 +0000
Message-ID: <112755.rc575231124@nixpkgs.nixlore.dev>
In-Reply-To: <112755.rc574790057@nixpkgs.nixlore.dev>
References: <112755@nixpkgs.nixlore.dev> <112755.rc574790057@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/112755#discussion_r575231124
X-GitHub-Login: 06kellyjac
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/cluster/tektoncd-cli/default.nix b/pkgs/applications/networking/cluster/tektoncd-cli/default.nix
> @@ -13,35 +13,47 @@ buildGoModule rec {
> [...]
> +    # Change the golden files to match our desired version
> +    sed -i "s/dev/${version}/" pkg/cmd/version/testdata/TestGetVersions-*.golden
>    '';
>  
>    installPhase = ''
> -    install bin/tkn -Dt $out/bin
> +    # Only install tkn
> +    install -D $GOPATH/bin/tkn $out/bin/tkn

The interface for `excludePackages` is really uncomfortable. It'd be nice if it could take an array like `subPackages`
