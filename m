From: "kira-bruneau" <kira-bruneau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gamemode: 1.6.1 -> 1.7
Date: Sat, 23 Jul 2022 02:44:22 +0000
Message-ID: <182511.rc928068500@nixpkgs.nixlore.dev>
In-Reply-To: <182511.patch.c0ec5a04a57f@nixpkgs.nixlore.dev>
References: <182511@nixpkgs.nixlore.dev> <182511.patch.c0ec5a04a57f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/182511#discussion_r928068500
X-GitHub-Login: kira-bruneau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/games/gamemode/default.nix b/pkgs/tools/games/gamemode/default.nix
> @@ -14,34 +14,22 @@
> [...]
> -      url = "https://github.com/FeralInteractive/gamemode/commit/b29aa903ce5acc9141cfd3960c98ccb047eca872.patch";
> -      sha256 = "LwBzBJQ7dfm2mFVSOSPjJP+skgV5N6h77i66L1Sq+ZM=";
> -    })
> -
>      # Add @libraryPath@ template variable to fix loading the PRELOAD library
>      ./preload-nix-workaround.patch
> +    # Do not install systemd sysusers configuration
> +    ./no-install-systemd-sysusers.patch

Hmm, yeah we definitely don't want this in the Nix package. The NixOS module uses the packaged polkit policies to let you run `cpugovctl` & `gpuclockctl` without root. Although, maybe we should consider refactoring that to require your user to be a part of the gamemode group, so not everyone can run them? (not for this PR though)

Either way, I think a meson option should be added upstream to disable it so we could get rid of the patch in a future update. https://github.com/FeralInteractive/gamemode/pull/339#issuecomment-1193045796
