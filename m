From: "viraptor" <viraptor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/rtkit: Disable debug logging and fix sd_notify
Date: Mon, 04 Jul 2022 10:50:26 +0000
Message-ID: <180102.rc912881257@nixpkgs.nixlore.dev>
In-Reply-To: <180102.patch.4ce6e2782e11@nixpkgs.nixlore.dev>
References: <180102@nixpkgs.nixlore.dev> <180102.patch.4ce6e2782e11@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/180102#discussion_r912881257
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

This feels like a terrible hack. Is this the right way to go considering this service is type `dbus`, so sd_notify doesn't really change the status anyway?
See https://github.com/heftig/rtkit/blob/c295fa849f52b487be6433e69e08b46251950399/rtkit-daemon.service.in#L23
According to [service docs](https://www.freedesktop.org/software/systemd/man/systemd.service.html#Type=) the notification is only interesting in case of `Type=notify`.
On fedora for example this works without log spam and without specific socket mapping.

Or from a different angle: What does having a "Status" line do for us in a service which is actively managed through a specified dbus topic?
