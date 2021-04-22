From: "ryantm" <ryantm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Disabling gdm.autoSuspend still auto suspends
Date: Thu, 22 Apr 2021 16:01:15 +0000
Message-ID: <100390.c824970976@nixpkgs.nixlore.dev>
In-Reply-To: <100390@nixpkgs.nixlore.dev>
References: <100390@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/100390#issuecomment-824970976
X-GitHub-Login: ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

After making these changes, it still suspended. Then I killed `gdm`, and since it has restarted it has not auto suspended. I'm not sure if this is the simplest thing, but what worked for me was:

* set `gdm.autoSuspsend = false`, rebuild NixOS
* 
  ```
  dconf write /org/gnome/settings-daemon/plugins/power/sleep-inactive-ac-timeout 0
  dconf write /org/gnome/settings-daemon/plugins/power/sleep-inactive-battery-timeout 0
  ```
* Kill `gdm` so it restarts
