From: "timokau" <timokau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] octoprint: fix tomli build issue with black
Date: Thu, 14 Apr 2022 08:26:29 +0000
Message-ID: <167718.rc850207461@nixpkgs.nixlore.dev>
In-Reply-To: <167718.rc849737051@nixpkgs.nixlore.dev>
References: <167718@nixpkgs.nixlore.dev> <167718.rc849737051@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/167718#discussion_r850207461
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

According to the website it looks like this could just as well be run on x86. My question is basically the same as in the other thread: Does this test failure indicate any issues that a user might see during actual usage?

If a new version that would fix these issues is already in release-candidate stage, maybe it would be better to use that instead. @gebner what do you think?
