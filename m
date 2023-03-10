From: "jansol" <jansol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Pipewire 0.3.67 + big module cleanup
Date: Fri, 10 Mar 2023 08:59:09 +0000
Message-ID: <220332.rc1132110049@nixpkgs.nixlore.dev>
In-Reply-To: <220332.patch.1fab86929f7d@nixpkgs.nixlore.dev>
References: <220332@nixpkgs.nixlore.dev> <220332.patch.1fab86929f7d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/220332#discussion_r1132110049
X-GitHub-Login: jansol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/pipewire/default.nix b/pkgs/development/libraries/pipewire/default.nix
> @@ -216,30 +206,7 @@ let
> [...]
> -          paths-lib = [
> -            "lib/alsa-lib/libasound_module_pcm_pipewire.so"
> -            "share/alsa-card-profile/mixer"
> -          ];
> -        };
> -      };
> -    };
> +    passthru.tests = nixosTests.installed-tests.pipewire;

Why delete the update script? A fair portion of updates are straightforward enough that they can be done automatically.

IIRC there is a generic updater script somewhere in lib(?) that could be used instead of removing the property entirely.
