From: "Izorkin" <Izorkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Revert systemd-coredump and polkit static GIDs
Date: Sun, 26 Feb 2023 08:21:09 +0000
Message-ID: <218365.c1445295974@nixpkgs.nixlore.dev>
In-Reply-To: <218365@nixpkgs.nixlore.dev>
References: <218365@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/218365#issuecomment-1445295974
X-GitHub-Login: Izorkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

In the installed system the group ID can be changed manually, then the warning will disappear:
```
sudo systemctl stop systemd-coredump.socket
sudo groupmod -g 151 systemd-coredump
```

Before the fixing of groups at a new installation of the system, I encountered a problem that the `unbound' service could not create a group. The first assumption was that the user and group IDs had different values.
 I decided to first try to fix default ID values and then check again to see if the `unbound` error occurs with new installation.
