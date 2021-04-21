From: "LeSuisse" <LeSuisse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cosign: use buildFlagsArray
Date: Wed, 21 Apr 2021 08:35:44 +0000
Message-ID: <120034.rc617316048@nixpkgs.nixlore.dev>
In-Reply-To: <120034.patch.5a304b17ed7d@nixpkgs.nixlore.dev>
References: <120034@nixpkgs.nixlore.dev> <120034.patch.5a304b17ed7d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/120034#discussion_r617316048
X-GitHub-Login: LeSuisse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/security/cosign/default.nix b/pkgs/tools/security/cosign/default.nix
> @@ -21,13 +21,15 @@ buildGoModule rec {
>  
>    subPackages = [ "cmd/cosign" ];
>  
> -  buildFlagsArray = [ "-ldflags=-s -w -X github.com/sigstore/cosign/cmd/cosign/cli.gitVersion=${version}" ];
> +  preBuild = ''
> +    buildFlagsArray+=("-ldflags" "-s -w -X github.com/sigstore/cosign/cmd/cosign/cli.gitVersion=v${version}")

Is there a difference with `buildFlagsArray`?

It seems the documentation recommends its usage:
https://github.com/NixOS/nixpkgs/blob/80b395015b7813cd9adf3ae2d50db15453485bef/doc/languages-frameworks/go.section.md#L115-L132
