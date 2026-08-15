From: "Deric-W" <Deric-W@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/fail2ban: add option to enable sending mail
Date: Sat, 15 Aug 2026 04:39:37 +0000
Message-ID: <157364.rc3788503810@nixpkgs.nixlore.dev>
In-Reply-To: <157364.patch.7fdb6f7c3746@nixpkgs.nixlore.dev>
References: <157364@nixpkgs.nixlore.dev> <157364.patch.7fdb6f7c3746@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/157364#discussion_r3788503810
X-GitHub-Login: Deric-W
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/security/fail2ban.nix b/nixos/modules/services/security/fail2ban.nix
> @@ -297,7 +324,7 @@ in
>          LogsDirectory = "fail2ban";
>          LogsDirectoryMode = "0750";
>          # Sandboxing
> -        ProtectSystem = "strict";
> +        ProtectSystem = mkIf (!cfg.mail.enable) "strict";

Is it possible to send mail with it being set to `"full"` or `true`?
