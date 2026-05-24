From: "RSWilli" <RSWilli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Gnome File Sharing doesn't work
Date: Sun, 24 May 2026 22:29:32 +0000
Message-ID: <234003.c4530285582@nixpkgs.nixlore.dev>
In-Reply-To: <234003@nixpkgs.nixlore.dev>
References: <234003@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/234003#issuecomment-4530285582
X-GitHub-Login: RSWilli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I just ran into this as well, and after some debugging I got it working. With the help of:

* https://discourse.gnome.org/t/help-what-is-the-port-range-that-gnome-user-share-uses/16793
* https://gitlab.gnome.org/GNOME/gnome-user-share/-/work_items/25
* https://gitlab.gnome.org/GNOME/gnome-user-share/-/work_items/28

Reasons why this didn't work:

1. The firewall blocks the port. Check if you have `networking.firewall.enable = true` (which is the default)
2. gnome user share chooses a random free port. This means you either need to disable the firewall or permit a whole range of ports (not quite sure what the actual range is).
3. The gnome UI didn't show me the port as part of the address, only the hostname. In my case it showed `dav://think` but I needed `dav://think:40561` on the other machine to access the files. I found this port using `ss` / `nmap`.

CC @bobby285271 @dasj19 @hedning @jtojnar
