From: "br337" <br337@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: NetworkManager + fortisslvpn can no longer connect after update
Date: Tue, 04 Jul 2023 14:37:26 +0000
Message-ID: <231038.c1620372061@nixpkgs.nixlore.dev>
In-Reply-To: <231038@nixpkgs.nixlore.dev>
References: <231038@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/231038#issuecomment-1620372061
X-GitHub-Login: br337
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

1. Internet access becomes very slow (pings to google.com and such). Internal DNS names aren't resolved even though they've been added to the VPN configuration.
2. The `/etc/ppp/` directory had to be created manually by me. It wasn't there before. I created it in order to add `ipcp-accept-remote` to the `options` file (which I also had to manually create). As for the prompt you gave me, the location doesn't seem to exist (`ls: cannot access '/etc/ppp/ip-up': No such file or directory`).
3. As described above, I had to manually create the `ppp` directory so that NetworkManager (or whatever service/process needs access to it) can read it. Which seemed to change something (since the error switched from `Peer refused to agree to his IP address` to `Can't execute /etc/ppp/ip-up: Permission denied`). The directory permissions look as such `drwxr-xr-x 2 root root   4096  4. Jul 12:31 ppp`. 
4. The `/etc/ppp/options` has been created by me manually as well. Any of the above stated files had to be created manually since they didn't exist and weren't created by other processes in the first place. The directory `/etc/ppp/` only includes the `options` file. Both of which have been added by me.
