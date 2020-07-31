From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/rspamd: add sandbox
Date: Fri, 31 Jul 2020 14:30:04 +0000
Message-ID: <93293.rc463645197@nixpkgs.nixlore.dev>
In-Reply-To: <93293.patch.3b6ef967f3ff@nixpkgs.nixlore.dev>
References: <93293@nixpkgs.nixlore.dev> <93293.patch.3b6ef967f3ff@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/93293#discussion_r463645197
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/mail/rspamd.nix b/nixos/modules/services/mail/rspamd.nix
> @@ -394,16 +394,43 @@ in
>        restartTriggers = [ rspamdDir ];
>  
>        serviceConfig = {
> -        ExecStart = "${pkgs.rspamd}/bin/rspamd ${optionalString cfg.debug "-d"} --user=${cfg.user} --group=${cfg.group} --pid=/run/rspamd.pid -c /etc/rspamd/rspamd.conf -f";

I just noticed one regression, when `postfix.enable = true`, then the rspamd socket is chowned to `postfix`. However this no longer works if rspamd is started as rspamd user right away because of lacking permissions.
