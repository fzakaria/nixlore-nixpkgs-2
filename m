From: "K900" <K900@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Pipewire 0.3.67 + big module cleanup
Date: Fri, 10 Mar 2023 09:13:08 +0000
Message-ID: <220332.rc1132125355@nixpkgs.nixlore.dev>
In-Reply-To: <220332.rc1132110049@nixpkgs.nixlore.dev>
References: <220332@nixpkgs.nixlore.dev> <220332.rc1132110049@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/220332#discussion_r1132125355
X-GitHub-Login: K900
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

r-ryantm and nix-update both understand fetchFromGitLab natively so we shouldn't need one.
