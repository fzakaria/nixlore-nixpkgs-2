From: "jeeger" <jeeger@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Printer is not recognized when SANE is enabled
Date: Fri, 25 Feb 2022 12:36:47 +0000
Message-ID: <147217.c1050817642@nixpkgs.nixlore.dev>
In-Reply-To: <147217@nixpkgs.nixlore.dev>
References: <147217@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/147217#issuecomment-1050817642
X-GitHub-Login: jeeger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Pretty sure it's a permission problem.
With cups enabled:
```
[root@ogion:/dev/bus/usb]# fd -l
drwxr-xr-x 2 root root      120 Feb 25 13:15 ./001
crw-rw-r-- 1 root root 189,   0 Feb 25 12:59 ./001/001
crw-rw-r-- 1 root root 189,   2 Feb 25 12:59 ./001/003
crw-rw-r-- 1 root root 189,   3 Feb 25 12:59 ./001/004
crw-rw-r-- 1 root lp   189,   8 Feb 25 13:15 ./001/009
drwxr-xr-x 2 root root       60 Feb 21 21:25 ./002
crw-rw-r-- 1 root root 189, 128 Feb 25 12:59 ./002/001
```

With sane, saned and cups enabled:
```
[root@ogion:/dev/bus/usb]# fd -l
drwxr-xr-x 2 root root         120 Feb 25 13:19 ./001
crw-rw-r-- 1 root root    189,   0 Feb 25 12:59 ./001/001
crw-rw-r-- 1 root root    189,   2 Feb 25 12:59 ./001/003
crw-rw-r-- 1 root root    189,   3 Feb 25 12:59 ./001/004
crw-rw-r-- 1 root scanner 189,   9 Feb 25 13:19 ./001/010
drwxr-xr-x 2 root root          60 Feb 21 21:25 ./002
crw-rw-r-- 1 root root    189, 128 Feb 25 12:59 ./002/001
```
After a reboot, permissions are back to the first case. I guess there's a problem with sane's udev rules.

Update: 
Sane or saned define udev rules that change the group of printer device nodes. I've tried setting `users.users.cups.extraGroups = [ "scanner" ];`, but libusb seems to do extra permission checking beyond the device nodes, so this doesn't allow cups to print.
