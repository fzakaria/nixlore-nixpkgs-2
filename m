From: "rski" <rski@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] xorg.xkeyboardconfig_custom: update for 2.39
Date: Thu, 20 Jul 2023 13:08:59 +0000
Message-ID: <244174.c1643898139@nixpkgs.nixlore.dev>
In-Reply-To: <244174@nixpkgs.nixlore.dev>
References: <244174@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/244174#issuecomment-1643898139
X-GitHub-Login: rski
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I tested this and it doesn't seem to have solved everything for me. 
```
 /nix/store/3p1sx59ny9qs6hbk298pgja0fvb4zcsa-setxkbmap-1.3.4/bin/setxkbmap -layout 'us,el' -option '' -option 'ctrl:nocaps' -option 'grp:rctrl_toggle'
Error loading new keyboard description
```
and journalctl says:
```
Jul 20 15:59:51 rski /usr/libexec/gdm-x-session[2116]: (EE) Error loading keymap /tmp/server-0.xkm
Jul 20 15:59:51 rski /usr/libexec/gdm-x-session[14598]: Errors from xkbcomp are not fatal to the X server
Jul 20 15:59:51 rski /usr/libexec/gdm-x-session[14598]: >                   Abandoning symbols file "default"
Jul 20 15:59:51 rski /usr/libexec/gdm-x-session[14598]: >                   Exiting
Jul 20 15:59:51 rski /usr/libexec/gdm-x-session[14598]: > Error:            Can't find file "el" for symbols include
Jul 20 15:59:51 rski /usr/libexec/gdm-x-session[14598]: The XKEYBOARD keymap compiler (xkbcomp) reports:
Jul 20 15:59:31 rski systemd[2004]: Failed to start Set up keyboard in X.
```
Unfortunately, this is kind of magic to me so I don't know if this change was meant to fix this or not. 
On my nixos laptop, running

`nix run github:NixOS/nixpkgs/master#xorg.setxkbmap -- -layout el` also produces the above
