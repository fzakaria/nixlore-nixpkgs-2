From: "viraptor" <viraptor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] flyctl: update to 0.1.62, disable autoupdate
Date: Fri, 21 Jul 2023 01:38:43 +0000
Message-ID: <244494.rc1270148178@nixpkgs.nixlore.dev>
In-Reply-To: <244494.patch.3dcfe6437002@nixpkgs.nixlore.dev>
References: <244494@nixpkgs.nixlore.dev> <244494.patch.3dcfe6437002@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/244494#discussion_r1270148178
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

This is written to the user directory. Specifically `~/.fly/config.yml` is being updated with `auto_update: false`. This is unlikely to change anything for the installed / deployed part.
If we want to disable the autoupdate because it doesn't work correctly with nixpkgs, we may need to remove it in the code.
