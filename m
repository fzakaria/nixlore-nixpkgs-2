From: "al3xtjames" <al3xtjames@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: smartd: notification scripts are broken
Date: Tue, 23 Aug 2022 01:13:54 +0000
Message-ID: <185095.c1223396730@nixpkgs.nixlore.dev>
In-Reply-To: <185095@nixpkgs.nixlore.dev>
References: <185095@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/185095#issuecomment-1223396730
X-GitHub-Login: al3xtjames
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Unfortunately I'm still seeing this after a7855f2235a1876f97473a76151fec2afa02b287:
```
Aug 22 20:07:23 host smartd[3706906]: Executing test of /nix/store/nbyq9gzr2p7zdp6lw9ql1ra864imlfp6-telegram_notify.sh to <nomailer> ...
Aug 22 20:07:23 host smartd[3706906]: Test of /nix/store/nbyq9gzr2p7zdp6lw9ql1ra864imlfp6-telegram_notify.sh to <nomailer> produced unexpected output (118 bytes) to STDOUT/STDERR:
Aug 22 20:07:23 host smartd[3706906]: /nix/store/2iwn0lzf58n7aqhrrzgifmvq5pwjhrm7-smartmontools-7.3/etc/smartd_warning.sh: line 125: sed: command not found
Aug 22 20:07:23 host smartd[3706906]: Test of /nix/store/nbyq9gzr2p7zdp6lw9ql1ra864imlfp6-telegram_notify.sh to <nomailer>: failed (32-bit/8-bit exit status: 32512/127)
```
This is what my configuration.nix looks like (the environment variables are set by overriding `systemd.services.smartd.serviceConfig.EnvironmentFile`:
```nix
{ config, pkgs, ... }:

let
  telegramNotify = pkgs.writeScript "telegram_notify.sh" ''
    ${pkgs.curl}/bin/curl -G \
      --data-urlencode "parse_mode=Markdown" \
      --data-urlencode "chat_id=$TELEGRAM_CHAT_ID" \
      --data-urlencode "text=$SMARTD_FULLMESSAGE" \
      "https://api.telegram.org/bot$TELEGRAM_BOT_TOKEN/sendMessage" >&/dev/null
  '';
in {
  services.smartd = {
    enable = true;
    autodetect = true;
    notifications.wall.enable = false;
    defaults.autodetected = "-m <nomailer> -M exec ${telegramNotify} -M test -a";
  };
}
```
I have `enableMail` set to false. https://github.com/NixOS/nixpkgs/pull/186809 only fixes the script bin path if `enableMail` is true (as far as I can tell).
