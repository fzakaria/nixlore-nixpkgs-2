From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gmailctl: install completion files
Date: Fri, 29 Oct 2021 04:33:33 +0000
Message-ID: <143214.rc738925928@nixpkgs.nixlore.dev>
In-Reply-To: <143214.rc737842116@nixpkgs.nixlore.dev>
References: <143214@nixpkgs.nixlore.dev> <143214.rc737842116@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/143214#discussion_r738925928
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/gmailctl/default.nix b/pkgs/applications/networking/gmailctl/default.nix
> @@ -14,6 +15,17 @@ buildGoModule rec {
> [...]
> +    installShellFiles
> +  ];
> +
> +  postInstall = ''
> +    for sh in bash zsh fish; do
> +      $out/bin/gmailctl completion $sh > gmailctl.$sh
> +      installShellCompletion --$sh gmailctl.$sh
> +    done

Thanks!
