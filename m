From: "dasJ" <dasJ@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/rtkit: Disable debug logging and fix sd_notify
Date: Mon, 04 Jul 2022 10:56:03 +0000
Message-ID: <180102.rc912885542@nixpkgs.nixlore.dev>
In-Reply-To: <180102.rc912881257@nixpkgs.nixlore.dev>
References: <180102@nixpkgs.nixlore.dev> <180102.rc912881257@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/180102#discussion_r912885542
X-GitHub-Login: dasJ
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/security/rtkit.nix b/nixos/modules/security/rtkit.nix
> @@ -32,6 +32,23 @@ with lib;
> [...]
> +    # logging redundant.
> +    # See also:
> +    # - https://github.com/heftig/rtkit/issues/22
> +    # - https://github.com/heftig/rtkit/issues/27
> +    systemd.services.rtkit-daemon = {
> +      environment.NOTIFY_SOCKET = "/fs/sd-notify";
> +      serviceConfig = {
> +        BindPaths = "/run/systemd/notify:/proc/fs/sd-notify";

sd_notify works with non-notify services as well. The reason to use `Type=notify` is startup notifications, not whether `sd_notify()` works. That is controlled by `NotifyAccess=`.

The `Status:` line is `Status: "Supervising 0 threads of 0 processes of 0 users."`, which is the same as the debug message that is logged constantly.
Fixing the status line is pretty irrelevant to me, I don't care about it at all, I just implemented it so people who care about the info that is being logged constantly have a way of accessing it that isn't annoying.
