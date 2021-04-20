From: "ryantm" <ryantm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Disabling gdm.autoSuspend still auto suspends
Date: Tue, 20 Apr 2021 18:39:00 +0000
Message-ID: <100390.c823512741@nixpkgs.nixlore.dev>
In-Reply-To: <100390@nixpkgs.nixlore.dev>
References: <100390@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/100390#issuecomment-823512741
X-GitHub-Login: ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Not sure if it will work yet, but I ran these commands to make my settings match the autosuspend = false settings:

```
[ryantm@home1:~]$ dconf dump /org/gnome/settings-daemon/plugins/power/
[/]
power-button-action='nothing'
sleep-inactive-ac-timeout=3600
sleep-inactive-ac-type='nothing'
sleep-inactive-battery-timeout=1800
sleep-inactive-battery-type='nothing'

[ryantm@home1:~]$ dconf write /org/gnome/settings-daemon/plugins/power/sleep-inactive-ac-timeout 0

[ryantm@home1:~]$ dconf dump /org/gnome/settings-daemon/plugins/power/
[/]
power-button-action='nothing'
sleep-inactive-ac-timeout=0
sleep-inactive-ac-type='nothing'
sleep-inactive-battery-timeout=1800
sleep-inactive-battery-type='nothing'

[ryantm@home1:~]$ dconf write /org/gnome/settings-daemon/plugins/power/sleep-inactive-battery-timeout 0

[ryantm@home1:~]$ dconf dump /org/gnome/settings-daemon/plugins/power/
[/]
power-button-action='nothing'
sleep-inactive-ac-timeout=0
sleep-inactive-ac-type='nothing'
sleep-inactive-battery-timeout=0
sleep-inactive-battery-type='nothing
```
