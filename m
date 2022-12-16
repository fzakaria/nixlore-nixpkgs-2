From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] symfony-cli: add missing compilation flags
Date: Fri, 16 Dec 2022 11:41:40 +0000
Message-ID: <206149.rc1050658838@nixpkgs.nixlore.dev>
In-Reply-To: <206149.rc1050533774@nixpkgs.nixlore.dev>
References: <206149@nixpkgs.nixlore.dev> <206149.rc1050533774@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/206149#discussion_r1050658838
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/symfony-cli/default.nix b/pkgs/development/tools/symfony-cli/default.nix
> @@ -12,12 +12,20 @@ buildGoModule rec {
> [...]
>    postInstall = ''
>      mv $out/bin/symfony-cli $out/bin/symfony
>    '';
>  
>    # Tests requires network access
> -  doCheck = false;
> +  checkPhase = ''
> +    $GOPATH/bin/symfony-cli

What info do you mean?
