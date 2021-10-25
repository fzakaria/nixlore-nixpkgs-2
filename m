From: "jficz" <jficz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Plasma hard-kills Brave browser on session end
Date: Mon, 25 Oct 2021 14:22:32 +0000
Message-ID: <142263.c950981704@nixpkgs.nixlore.dev>
In-Reply-To: <142263@nixpkgs.nixlore.dev>
References: <142263@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/142263#issuecomment-950981704
X-GitHub-Login: jficz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Nothing interesting related to the reboots or shutdowns but there is something on startup:
```
[   44.918159] traps: brave[21771] trap int3 ip:55c3db0b3565 sp:7fff1fba5820 error:0 in brave[55c3d6dab000+9a6d000]
```

If you were looking for OOMs then no, there were none, the box has plenty of RAM and some SSD swap on top of that.

The line above obviously happened after startup but I'm not yet sure if it was during Plasma session start or after I started Brave manually. I'm going to investigate that further.

Also Brave "crashed" on me again on logout (without reboot) so, go figure.

So far I didn't spot anything else out of the ordinary, except maybe Teams, which autostarts on session startup and always fails with "We're sorry—we've run into an issue" and needs to be restarted because there is no connectivity that soon on session start.
