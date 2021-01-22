From: "pinpox" <pinpox@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] home-assistant: 2020.12.2 -> 2021.1.0 (+entourage)
Date: Fri, 22 Jan 2021 16:23:48 +0000
Message-ID: <108602.c765526216@nixpkgs.nixlore.dev>
In-Reply-To: <108602@nixpkgs.nixlore.dev>
References: <108602@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/108602#issuecomment-765526216
X-GitHub-Login: pinpox
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Mic92 I ran `sudo nix-collect-garbage` then build on the machine itself (without krops) again successfully:

```
pinpox@birne /var/src/machine-config main* 7s
▸ sudo nixos-rebuild -v --show-trace --flake ".#birne" switch
warning: Git tree '/var/src/machine-config' is dirty
building the system configuration...
warning: Git tree '/var/src/machine-config' is dirty
updating GRUB 2 menu...
activating the configuration...
setting up /etc...
reloading user units for pinpox...
setting up tmpfiles
the following new units were started: cfdyndns.service
```
I can see, that home-assistant is running:

```

pinpox@birne /var/src/machine-config main*
▸ netstat -tulpn
(Not all processes could be identified, non-owned process info
 will not be shown, you would have to be root to see it all.)
Active Internet connections (only servers)
Proto Recv-Q Send-Q Local Address           Foreign Address         State       PID/Program name
tcp        0      0 0.0.0.0:80              0.0.0.0:*               LISTEN      -
tcp        0      0 127.0.0.1:8123          0.0.0.0:*               LISTEN      -
tcp        0      0 0.0.0.0:443             0.0.0.0:*               LISTEN      -
tcp        0      0 192.168.7.4:2812        0.0.0.0:*               LISTEN      -
tcp6       0      0 :::80                   :::*                    LISTEN      -
tcp6       0      0 :::22                   :::*                    LISTEN      -
tcp6       0      0 :::443                  :::*                    LISTEN      -
udp        0      0 0.0.0.0:68              0.0.0.0:*                           -
udp        0      0 0.0.0.0:58460           0.0.0.0:*                           -
udp6       0      0 :::546                  :::*                                -
udp6       0      0 :::58460                :::*                                -
```

But I can't access it. I tried using the configured url or the localhost IP on the machine itself:
```
pinpox@birne /var/src/machine-config main*
▸ curl 127.0.0.1:8123
404: Not Found
```
Is there any configuration needed to enable the WebUI? The configuration I'm using is this: https://termbin.com/j5d3
