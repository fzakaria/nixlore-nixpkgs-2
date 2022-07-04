From: "dasJ" <dasJ@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/rtkit: Disable debug logging and fix sd_notify
Date: Mon, 04 Jul 2022 11:00:11 +0000
Message-ID: <180102.rc912888547@nixpkgs.nixlore.dev>
In-Reply-To: <180102.rc912881257@nixpkgs.nixlore.dev>
References: <180102@nixpkgs.nixlore.dev> <180102.rc912881257@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/180102#discussion_r912888547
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

Agree but it was disabling chroot() vs messing with /proc and while I agree with you that this is very ugly, it's the solution that doesn't lower security.
