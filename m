From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] airgeddon: init at 11.01
Date: Mon, 23 May 2022 15:13:35 +0000
Message-ID: <173885.rc879575952@nixpkgs.nixlore.dev>
In-Reply-To: <173885.rc878883245@nixpkgs.nixlore.dev>
References: <173885@nixpkgs.nixlore.dev> <173885.rc878883245@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/173885#discussion_r879575952
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/networking/airgeddon/default.nix b/pkgs/tools/networking/airgeddon/default.nix
> @@ -0,0 +1,126 @@
> [...]
> +, reaverwps-t6x # Could be the upstream version too
> +, wireshark-cli
> +  # Support groups
> +, supportWpaWps ? true # Most common use-case
> +, supportHashCracking ? false
> +, supportEvilTwin ? false
> +}:
> +with lib;

In general we prefer not to use top-level `lib` because this polutes the global namespace. Also `with` is kinda problematic for performance reasons.
