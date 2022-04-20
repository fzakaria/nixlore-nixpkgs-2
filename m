From: "gador" <gador@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] octoprint: fix tomli build issue with black
Date: Wed, 20 Apr 2022 07:16:53 +0000
Message-ID: <167718.rc853803724@nixpkgs.nixlore.dev>
In-Reply-To: <167718.rc849737051@nixpkgs.nixlore.dev>
References: <167718@nixpkgs.nixlore.dev> <167718.rc849737051@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/167718#discussion_r853803724
X-GitHub-Login: gador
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

@timokau could you have a look at the release candidate pr? Unfortunately, I doesn't build because of an upstream build error of sentry-sdk (#169130), but worked fine before, and should build fine again once the issues in sentry-sdk are resolved.
