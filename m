From: "lilyinstarlight" <lilyinstarlight@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/regreet: init
Date: Fri, 17 Mar 2023 22:48:47 +0000
Message-ID: <221075.rc1140786753@nixpkgs.nixlore.dev>
In-Reply-To: <221075.rc1140785700@nixpkgs.nixlore.dev>
References: <221075@nixpkgs.nixlore.dev> <221075.rc1140785700@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/221075#discussion_r1140786753
X-GitHub-Login: lilyinstarlight
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/programs/regreet.nix b/nixos/modules/programs/regreet.nix
> @@ -0,0 +1,75 @@
> [...]
> +        [ReGreet Readme](https://github.com/rharish101/ReGreet#set-as-default-session).
> +
> +        A minimal configuration that launches ReGreet in {command}`cage` is
> +        enabled by this module by default.
> +      '';
> +    };
> +
> +    package = lib.mkPackageOptionMD pkgs [ "greetd" "regreet" ] { };

You have to use a list when the package is in a packageset (i.e. you normally do `pkgs.greetd.regreet`). If you do `"greetd.regreet"` instead of `[ "greetd" "regreet" ]` it will say the package is not found
