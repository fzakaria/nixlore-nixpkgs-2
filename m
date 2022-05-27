From: "kampka" <kampka@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pipewire: add option to disable systemd support
Date: Fri, 27 May 2022 16:07:29 +0000
Message-ID: <174774.rc883752513@nixpkgs.nixlore.dev>
In-Reply-To: <174774.rc883734271@nixpkgs.nixlore.dev>
References: <174774@nixpkgs.nixlore.dev> <174774.rc883734271@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/174774#discussion_r883752513
X-GitHub-Login: kampka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/pipewire/default.nix b/pkgs/development/libraries/pipewire/default.nix
> @@ -6,7 +6,9 @@
>  , python3
>  , meson
>  , ninja
> +, eudev
>  , systemd
> +, enableSystemd ? stdenv.isLinux

Not really. Technically, pipewire supports more platforms than both `systemd` and `eudev`, but that's out of scope for now I guess.
I changed the default to simply `true`, if someone has a need to be more restrictive (eg. `hostPlatform.isStatic` ) we can revisit this I'd say.
