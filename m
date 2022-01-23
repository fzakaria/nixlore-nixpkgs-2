From: "06kellyjac" <06kellyjac@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] syft: init at 0.36.0
Date: Sun, 23 Jan 2022 09:43:23 +0000
Message-ID: <155016.rc790251461@nixpkgs.nixlore.dev>
In-Reply-To: <155016.rc790206978@nixpkgs.nixlore.dev>
References: <155016@nixpkgs.nixlore.dev> <155016.rc790206978@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/155016#discussion_r790251461
X-GitHub-Login: 06kellyjac
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/admin/syft/default.nix b/pkgs/tools/admin/syft/default.nix
> @@ -0,0 +1,63 @@
> [...]
> +
> +  # tests require a running docker instance
> +  doCheck = false;
> +
> +  postInstall = ''
> +    # avoid update checks when generating completions
> +    export SYFT_CHECK_FOR_APP_UPDATE=false
> +

That disables it only while running the command in the nix build sandbox. Otherwise it tries to hit github.com when getting the completion scripts.

Env vars arent preserved & it doesnt change the resultinh binary in any way. If you build an old version and run it you'll see the "you should update" messages as usual
