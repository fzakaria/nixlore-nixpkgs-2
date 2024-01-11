From: "generic-github-user" <generic-github-user@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Can't mount iphone
Date: Thu, 11 Jan 2024 22:15:41 +0000
Message-ID: <152592.c1888055575@nixpkgs.nixlore.dev>
In-Reply-To: <152592@nixpkgs.nixlore.dev>
References: <152592@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/152592#issuecomment-1888055575
X-GitHub-Login: generic-github-user
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm having the same issue. Sometimes I get the "No device found!" error from ifuse, other times ifuse silently fails (the process starts but the target directory is hidden and/or empty, when accessible). `systemctl status usbmuxd` reports the following (for example):

```
Jan 11 17:07:02 nixos usbmuxd[5837]: [17:07:02.714][1] failed to recv_data on client 17 with error=client 17 disconnected! code=6750218
Jan 11 17:08:02 nixos usbmuxd[5837]: [17:08:02.752][1] no connection found with snum=1
Jan 11 17:08:11 nixos usbmuxd[5837]: [17:08:11.138][1] failed to recv_data on client 19 with error=client 19 disconnected! code=6750218
Jan 11 17:08:11 nixos usbmuxd[5837]: [17:08:11.139][1] failed to recv_data on client -1 with error=graceful kill code=24313866
Jan 11 17:08:11 nixos usbmuxd[5837]: [17:08:11.142][1] failed to recv_data on client 15 with error=client 15 disconnected! code=6750218
Jan 11 17:08:11 nixos usbmuxd[5837]: [17:08:11.142][1] failed to recv_data on client 20 with error=client 20 disconnected! code=6750218
Jan 11 17:08:11 nixos usbmuxd[5837]: [17:08:11.144][1] failed to recv_data on client 18 with error=client 18 disconnected! code=6750218
Jan 11 17:08:16 nixos usbmuxd[5837]: [17:08:16.174][1] no connection found with snum=1
Jan 11 17:08:17 nixos usbmuxd[5837]: [17:08:17.877][1] failed to connect client dport=49253 error=assure failed code=20250631
Jan 11 17:08:17 nixos usbmuxd[5837]: [17:08:17.877][1] failed to recv_data on client 21 with error=assure failed code=25165834
```

I was able to get it working briefly last night by restarting usbmuxd, mounting to `/run/media/anna/ifuse` and opening the parent directory in Dolphin as an administrator, but have been unable to recreate this since. I suspect that the device stops trusting my computer for some reason, but does not renew the "Trust this computer?" modal, and all further connections fail until I restart the system.

Edit: I've also tried the kio-fuse and gvfs approaches, no luck there either.
