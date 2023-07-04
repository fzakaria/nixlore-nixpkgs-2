From: "DimitriPapadopoulos" <DimitriPapadopoulos@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: NetworkManager + fortisslvpn can no longer connect after update
Date: Tue, 04 Jul 2023 14:25:49 +0000
Message-ID: <231038.c1620347001@nixpkgs.nixlore.dev>
In-Reply-To: <231038@nixpkgs.nixlore.dev>
References: <231038@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/231038#issuecomment-1620347001
X-GitHub-Login: DimitriPapadopoulos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Unfortunately, I had to revert the change in [1.20.4](https://github.com/adrienverge/openfortivpn/issues/1115) in [1.20.5](https://github.com/adrienverge/openfortivpn/issues/1121), because it breaks macOS and NetworkManager-fortivpnssl with pppd 2.4.9, until I can find time to understand and solve the problem.
1. What exactly doesn't work? Your log suggests that the tunnel is up, so I guess routing is broken.
2. Routing is probably broken because of `Can't execute /etc/ppp/ip-up: Permission denied`, which raises the question of who or what created `/etc/ppp/ip-up`. And what is the output of `ls -l /etc/ppp/ip-up`?
3. As for message `Failed to create /etc/ppp/resolv.conf: No such file or directory` suggests directory `/etc/ppp` might be missing, which is not the case. Why?
4. And finally, the options in `/etc/ppp/options` might not be sufficient. Who or what created this file?
