From: "Izorkin" <Izorkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/mastodon: enable hardening mode
Date: Wed, 24 Mar 2021 15:30:40 +0000
Message-ID: <113190.rc600594626@nixpkgs.nixlore.dev>
In-Reply-To: <113190.rc600515255@nixpkgs.nixlore.dev>
References: <113190@nixpkgs.nixlore.dev> <113190.rc600515255@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/113190#discussion_r600594626
X-GitHub-Login: Izorkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/mastodon.nix b/nixos/modules/services/web-apps/mastodon.nix
> @@ -43,8 +43,32 @@ let
> [...]
>      UMask = "0027";
> +    # Capabilities
> +    CapabilityBoundingSet = "";
> +    # Security
> +    NoNewPrivileges = true;
>      # Sandboxing
> +    ProtectSystem = "strict";
> +    ProtectHome = true;

In upstream Mastodon used home directory - `/home/mastodon`.
With `ProtectHome = true;` mastodon not working:
```
Mar 24 15:29:32 mastodon-test systemd[1]: Started mastodon-web.
Mar 24 15:29:32 mastodon-test systemd[1533]: mastodon-web.service: Changing to the requested working directory failed: Permission denied
Mar 24 15:29:32 mastodon-test systemd[1533]: mastodon-web.service: Failed at step CHDIR spawning /home/mastodon/.rbenv/shims/bundle: Permission denied
Mar 24 15:29:32 mastodon-test systemd[1]: mastodon-web.service: Main process exited, code=exited, status=200/CHDIR
Mar 24 15:29:32 mastodon-test systemd[1]: mastodon-web.service: Failed with result 'exit-code'.
Mar 24 15:29:33 mastodon-test systemd[1]: mastodon-web.service: Scheduled restart job, restart counter is at 4.
Mar 24 15:29:33 mastodon-test systemd[1]: Stopped mastodon-web.

```
