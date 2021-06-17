From: "ryantm" <ryantm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Remmina won't start
Date: Thu, 17 Jun 2021 23:12:07 +0000
Message-ID: <126964.c863618855@nixpkgs.nixlore.dev>
In-Reply-To: <126964@nixpkgs.nixlore.dev>
References: <126964@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/126964#issuecomment-863618855
X-GitHub-Login: ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi, @alsvartr. Sorry you are having trouble, and thanks for the report!

I was not able to reproduce this issue.
1. I moved all my remmina directories `~/.remmina` `~/.config/remmina` and `~/.local/remmina` away
2. Did this:
```
[ryantm@home2:~]$ nix-shell -p remmina

[nix-shell:~]$ remmina
Load modules from /nix/store/z222gxy7501kscxpl6qrnahznz7v504g-remmina-1.4.13/lib/remmina/plugins
Remmina plugin glibsecret (type=Secret) has been registered, but is not yet initialized/activated. The initialization order is 2000.
The glibsecret secret plugin  has been initialized and it will be your default secret plugin
StatusNotifier/Appindicator support: not supported by desktop. libappindicator will try to fallback to GtkStatusIcon/xembed
Running under GNOME Shell version 40.1

(org.remmina.Remmina:70421): Gtk-WARNING **: 16:05:12.434: gtk_menu_attach_to_widget(): menu already attached to GtkMenuItem


^C

[nix-shell:~]$ which remmina
/nix/store/z222gxy7501kscxpl6qrnahznz7v504g-remmina-1.4.13/bin/remmina
$  nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 5.12.9, NixOS, 21.11.20210610.432fc2d (Porcupine)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.4pre20210601_5985b8b`
 - nixpkgs: `/nix/store/7dm86a18hp3hm40f7rjrh8x5kd6qsavj-source`
```

And remmina started fine for me.

1. Which desktop manager are you using?
2. Maybe try clearing out all those state directories in case something bad is there?
