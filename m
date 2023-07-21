From: "viraptor" <viraptor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] flyctl: update to 0.1.62, disable autoupdate
Date: Fri, 21 Jul 2023 01:50:17 +0000
Message-ID: <244494.rc1270152450@nixpkgs.nixlore.dev>
In-Reply-To: <244494.rc1270148178@nixpkgs.nixlore.dev>
References: <244494@nixpkgs.nixlore.dev> <244494.rc1270148178@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/244494#discussion_r1270152450
X-GitHub-Login: viraptor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/web/flyctl/default.nix b/pkgs/development/web/flyctl/default.nix
> @@ -43,6 +43,8 @@ buildGoModule rec {
>        --fish <($out/bin/flyctl completion fish) \
>        --zsh <($out/bin/flyctl completion zsh)
>      ln -s $out/bin/flyctl $out/bin/fly
> +    # If autoupdate is true, we get into an autoupdate loop
> +    $out/bin/flyctl settings autoupdate disable

We could change the default for example: https://github.com/superfly/flyctl/blob/e1eef70774c9b1601a68d88713816053528e5d73/internal/config/config.go#L144
