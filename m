From: "ajs124" <ajs124@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/dovecot: Switch systemd service type to notify
Date: Fri, 20 Aug 2021 14:31:53 +0000
Message-ID: <134940.rc692994261@nixpkgs.nixlore.dev>
In-Reply-To: <134940.patch.60c8c645953f@nixpkgs.nixlore.dev>
References: <134940@nixpkgs.nixlore.dev> <134940.patch.60c8c645953f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/134940#discussion_r692994261
X-GitHub-Login: ajs124
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/mail/dovecot.nix b/nixos/modules/services/mail/dovecot.nix
> @@ -429,7 +429,9 @@ in
>  
>        startLimitIntervalSec = 60;  # 1 min
>        serviceConfig = {
> +        Type = "notify";
>          ExecStart = "${dovecotPkg}/sbin/dovecot -F";
> +        ExecStop = "${dovecotPkg}/sbin/doveadm stop";

I'm not sure if this actually does what we want. Looking at the [relevant systemd documentation](https://www.freedesktop.org/software/systemd/man/systemd.service.html#ExecStop=), one thing sticks out: "it is usually not sufficient to specify a command for this setting that only asks the service to terminate (for example, by sending some form of termination signal to it), but does not wait for it to do so". Does doveadm do that?
