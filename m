From: "lilyinstarlight" <lilyinstarlight@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/regreet: init
Date: Thu, 16 Mar 2023 21:47:28 +0000
Message-ID: <221075.rc1139390546@nixpkgs.nixlore.dev>
In-Reply-To: <221075.patch.692c28ec10f0@nixpkgs.nixlore.dev>
References: <221075@nixpkgs.nixlore.dev> <221075.patch.692c28ec10f0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/221075#discussion_r1139390546
X-GitHub-Login: lilyinstarlight
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/programs/regreet.nix b/nixos/modules/programs/regreet.nix
> @@ -0,0 +1,67 @@
> [...]
> +        {option}`services.greetd.settings.default_session` should contain the
> +        appropriate configuration to launch
> +        {option}`config.programs.regreet.package`. For examples, see the
> +        [ReGreet Readme](https://github.com/rharish101/ReGreet#set-as-default-session).
> +      '';
> +    };
> +
> +    package = lib.mkPackageOptionMD pkgs "regreet" { };

```suggestion
    package = lib.mkPackageOptionMD pkgs [ "greetd" "regreet" ] { };
```

This is only available as `pkgs.greetd.regreet`, right, not as `pkgs.regreet`?
