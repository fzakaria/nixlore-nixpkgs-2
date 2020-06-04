From: "pstch" <pstch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/dbus : Restarting the dbus service blocks for +5 seconds, waiting for a timeout on nscd
Date: Thu, 04 Jun 2020 07:05:57 +0000
Message-ID: <89123.c638647983@nixpkgs.nixlore.dev>
In-Reply-To: <89123@nixpkgs.nixlore.dev>
References: <89123@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/89123#issuecomment-638647983
X-GitHub-Login: pstch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Here is the output of "journalctl -f" while restarting dbus twice : [dbus-restart-logs.txt](https://github.com/NixOS/nixpkgs/files/4728105/dbus-restart-logs.txt). This was done on another machine, without a display manager.
 
These are the commands that were executed to restart dbus:

```
[root@tinix:~]# date; time systemctl restart dbus
Thu 04 Jun 2020 08:56:09 AM CEST

real	0m0.013s
user	0m0.001s
sys	0m0.004s

[root@tinix:~]# date; time systemctl restart dbus
Thu 04 Jun 2020 08:56:10 AM CEST

real	0m5.020s
user	0m0.002s
sys	0m0.004s

```

The problem is intermittent, and didn't show in the log I shared to show that the display manager fails, but it does happen on this machine as well. Most of the time, the first time I restart it there is no delay, and there is a ~5 seconds (sometimes more, sometimes less) delay on the following restart. However, in some cases, this delay happens at the first attempt to restart D-Bus.

I'm not sure if the `strace` logs I shared are relevant, since sometimes the delay is less than 5 seconds, and since as the logs show the delay is when stopping D-Bus rather than starting it.
