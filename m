From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cmctl: fix version encoded inside binary
Date: Wed, 03 Aug 2022 12:35:30 +0000
Message-ID: <184978.rc936609013@nixpkgs.nixlore.dev>
In-Reply-To: <184978.patch.2c2366f68134@nixpkgs.nixlore.dev>
References: <184978@nixpkgs.nixlore.dev> <184978.patch.2c2366f68134@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/184978#discussion_r936609013
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/cluster/cmctl/default.nix b/pkgs/applications/networking/cluster/cmctl/default.nix
> @@ -19,6 +24,8 @@ buildGoModule rec {
>      "-s" "-w"
>      "-X github.com/cert-manager/cert-manager/cmd/ctl/pkg/build.name=cmctl"
>      "-X github.com/cert-manager/cert-manager/cmd/ctl/pkg/build/commands.registerCompletion=true"
> +    "-X github.com/cert-manager/cert-manager/pkg/util.AppVersion=v${version}"
> +    "-X github.com/cert-manager/cert-manager/pkg/util.AppGitCommit=${src.rev}"

```suggestion
    "-X github.com/cert-manager/cert-manager/pkg/util.AppVersion=v${src.rev}"
    "-X github.com/cert-manager/cert-manager/pkg/util.AppGitCommit=${src.rev}"
```
