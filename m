From: "LeSuisse" <LeSuisse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cosign: use buildFlagsArray
Date: Wed, 21 Apr 2021 08:49:31 +0000
Message-ID: <120034.rc617326603@nixpkgs.nixlore.dev>
In-Reply-To: <120034.rc617316048@nixpkgs.nixlore.dev>
References: <120034@nixpkgs.nixlore.dev> <120034.rc617316048@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/120034#discussion_r617326603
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

Thanks for the explanation, should not the Go documentation be updated?
