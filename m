From: "augustebaum" <augustebaum@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] bumblebee-status: init at 2.2.0
Date: Tue, 03 Oct 2023 09:57:13 +0000
Message-ID: <254772.rc1343838940@nixpkgs.nixlore.dev>
In-Reply-To: <254772.rc1342875153@nixpkgs.nixlore.dev>
References: <254772@nixpkgs.nixlore.dev> <254772.rc1342875153@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/254772#discussion_r1343838940
X-GitHub-Login: augustebaum
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/window-managers/i3/bumblebee-status/plugins.nix b/pkgs/applications/window-managers/i3/bumblebee-status/plugins.nix
> @@ -0,0 +1,377 @@
> [...]
> +    }: rec {
> +      inherit name requires requiresUnpackaged optional;
> +      warnings =
> +        let
> +          warn = dep: ''Plugin "${name}": Dependency `${dep}` is not known to be contained in Nixpkgs, so plugin might fail at runtime.'';
> +          requiresUnpackagedWarnings = map warn requiresUnpackaged;
> +        in
> +        warnings ++ requiresUnpackagedWarnings;

Replaced dead code with a comment.
