From: "kalbasit" <kalbasit@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tektoncd-cli: cleanup
Date: Thu, 11 Feb 2021 20:38:21 +0000
Message-ID: <112755.rc574810870@nixpkgs.nixlore.dev>
In-Reply-To: <112755.rc574790057@nixpkgs.nixlore.dev>
References: <112755@nixpkgs.nixlore.dev> <112755.rc574790057@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/112755#discussion_r574810870
X-GitHub-Login: kalbasit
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

I think we should use `subPackages` and use postInstall to install completions and man pages rather than overriding the installPhase IMO.
