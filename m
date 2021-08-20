From: "dminuoso" <dminuoso@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/dovecot: Switch systemd service type to notify
Date: Fri, 20 Aug 2021 16:30:57 +0000
Message-ID: <134940.c902813787@nixpkgs.nixlore.dev>
In-Reply-To: <134940@nixpkgs.nixlore.dev>
References: <134940@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/134940#issuecomment-902813787
X-GitHub-Login: dminuoso
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yes. See https://github.com/dovecot/core/blob/master/src/doveadm/doveadm-master.c#L70

> On 20. Aug 2021, at 16:32, ajs124 ***@***.***> wrote:
> 
> ﻿
> @ajs124 commented on this pull request.
> 
> In nixos/modules/services/mail/dovecot.nix:
> 
> >          ExecStart = "${dovecotPkg}/sbin/dovecot -F";
> +        ExecStop = "${dovecotPkg}/sbin/doveadm stop";
> I'm not sure if this actually does what we want. Looking at the relevant systemd documentation, one thing sticks out: "it is usually not sufficient to specify a command for this setting that only asks the service to terminate (for example, by sending some form of termination signal to it), but does not wait for it to do so". Does doveadm do that?
> 
> —
> You are receiving this because you authored the thread.
> Reply to this email directly, view it on GitHub, or unsubscribe.
> Triage notifications on the go with GitHub Mobile for iOS or Android.
