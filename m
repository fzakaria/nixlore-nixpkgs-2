From: "viraptor" <viraptor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/rtkit: Disable debug logging and fix sd_notify
Date: Mon, 04 Jul 2022 10:58:30 +0000
Message-ID: <180102.rc912887328@nixpkgs.nixlore.dev>
In-Reply-To: <180102.rc912881257@nixpkgs.nixlore.dev>
References: <180102@nixpkgs.nixlore.dev> <180102.rc912881257@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/180102#discussion_r912887328
X-GitHub-Login: viraptor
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

Digging into this more, adding notification won't influence the logs, since they're both sent anyway: https://github.com/heftig/rtkit/blob/c295fa849f52b487be6433e69e08b46251950399/rtkit-daemon.c#L1435-L1446

I think bumping up the log level is a good idea, but otherwise the behaviour should be either fixed upstream or patched. The whole `chroot("/proc")` could be replaced with a strict filesystem protection at service level anyway which would unbreak the status notification. (disable [do_chroot](https://github.com/heftig/rtkit/blob/c295fa849f52b487be6433e69e08b46251950399/rtkit-daemon.c#L2160)) But messing with mounting over random `/proc` directories is just... yuck.
