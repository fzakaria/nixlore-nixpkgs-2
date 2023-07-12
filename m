From: "datafoo" <datafoo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: services.gitlab-runner: systemd-networkd tries to manage network links
Date: Wed, 12 Jul 2023 07:18:27 +0000
Message-ID: <242062.c1631979534@nixpkgs.nixlore.dev>
In-Reply-To: <242062@nixpkgs.nixlore.dev>
References: <242062@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/242062#issuecomment-1631979534
X-GitHub-Login: datafoo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I forgot to indicate that the issue is not appearing all the time I run my CI pipelines. It comes randomly.

I tried starting the a container from the cli but everything seems fine. The logs starting from "Jul 12 07:15:30" are for the manually started container.

```bash
[root@mymachine.example.com:~]# docker run alpine

[root@mymachine.example.com:~]# journalctl -u systemd-networkd.service -f
Jul 12 07:10:44 mymachine systemd-networkd[1739]: veth36bbb91: Link DOWN
Jul 12 07:10:44 mymachine systemd-networkd[1739]: veth20f9be7: Lost carrier
Jul 12 07:10:44 mymachine systemd-networkd[1739]: veth20f9be7: Link DOWN
Jul 12 07:10:45 mymachine systemd-networkd[1739]: docker0: Lost carrier
Jul 12 07:15:30 mymachine systemd-networkd[1739]: veth26607e9: Link UP
Jul 12 07:15:31 mymachine systemd-networkd[1739]: veth26607e9: Gained carrier
Jul 12 07:15:31 mymachine systemd-networkd[1739]: docker0: Gained carrier
Jul 12 07:15:31 mymachine systemd-networkd[1739]: veth26607e9: Lost carrier
Jul 12 07:15:31 mymachine systemd-networkd[1739]: veth26607e9: Link DOWN
Jul 12 07:15:31 mymachine systemd-networkd[1739]: docker0: Lost carrier
```
