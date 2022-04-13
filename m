From: "timokau" <timokau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] octoprint: fix tomli build issue with black
Date: Wed, 13 Apr 2022 17:37:56 +0000
Message-ID: <167718.rc849737051@nixpkgs.nixlore.dev>
In-Reply-To: <167718.patch.4610a7fbcc99@nixpkgs.nixlore.dev>
References: <167718@nixpkgs.nixlore.dev> <167718.patch.4610a7fbcc99@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/167718#discussion_r849737051
X-GitHub-Login: timokau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/octoprint/default.nix b/pkgs/applications/misc/octoprint/default.nix
> @@ -249,6 +255,8 @@ let
>                  "test_cookies.py"
>                  # requires network
>                  "test_worker.py"
> +                # fails on aarch64
> +                "test_server_events.py"

Is this safe to ignore, or should we rather mark the package as broken on aarch64?
