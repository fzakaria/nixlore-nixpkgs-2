From: "apfelkuchen6" <apfelkuchen6@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] mpd-notification: init at 0.8.7
Date: Thu, 22 Jun 2023 18:17:36 +0000
Message-ID: <239104.rc1238882337@nixpkgs.nixlore.dev>
In-Reply-To: <239104.patch.1009283759da@nixpkgs.nixlore.dev>
References: <239104@nixpkgs.nixlore.dev> <239104.patch.1009283759da@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/239104#discussion_r1238882337
X-GitHub-Login: apfelkuchen6
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/audio/mpd-notification/default.nix b/pkgs/tools/audio/mpd-notification/default.nix
> @@ -0,0 +1,57 @@
> [...]
> +   installPhase = ''
> +    runHook preInstall
> +
> +    mkdir -p $out/bin
> +    mv mpd-notification $out/bin
> +
> +    mkdir -p $out/lib/systemd/user
> +    cp systemd/mpd-notification.service $out/lib/systemd/user

I just noticed that the systemd unit contains a hardcoded path that needs to be substituted.

Can you also rename the PR to `mpd-notification: init at 0.8.7`?

Other than that, this should be good to merge
