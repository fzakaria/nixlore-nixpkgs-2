From: "ambroisie" <ambroisie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] woodpecker-{agent,cli,server}: init at 0.15.3
Date: Fri, 24 Jun 2022 12:33:50 +0000
Message-ID: <178441.rc906018762@nixpkgs.nixlore.dev>
In-Reply-To: <178441.rc905924491@nixpkgs.nixlore.dev>
References: <178441@nixpkgs.nixlore.dev> <178441.rc905924491@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/178441#discussion_r906018762
X-GitHub-Login: ambroisie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/continuous-integration/woodpecker/server.nix b/pkgs/development/tools/continuous-integration/woodpecker/server.nix
> @@ -0,0 +1,33 @@
> [...]
> +in
> +buildGoModule {
> +  pname = "woodpecker-server";
> +  inherit version src ldflags postBuild;
> +  vendorSha256 = null;
> +
> +  postPatch = ''
> +    cp -r ${woodpecker-frontend} web/dist

Results in the following error :
```
> Building subPackage ./cmd/server
> web/web.go:10:12: pattern dist/*: cannot embed directory dist/assets: in non-directory dist
```
