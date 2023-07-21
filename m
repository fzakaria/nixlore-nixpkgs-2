From: "viraptor" <viraptor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] flyctl: update to 0.1.62, disable autoupdate
Date: Fri, 21 Jul 2023 07:00:55 +0000
Message-ID: <244494.rc1270296565@nixpkgs.nixlore.dev>
In-Reply-To: <244494.rc1270148178@nixpkgs.nixlore.dev>
References: <244494@nixpkgs.nixlore.dev> <244494.rc1270148178@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/244494#discussion_r1270296565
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

A patch is likely more effective here... It's a larger file and may include a few cases of a similar line. You can make a patch and add it to `patches = [ ... ];` list in the package.

Although you could also ask upstream to provide some compile-time or environment-variable managed way to turn it off.
