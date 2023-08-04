From: "dminuoso" <dminuoso@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: NetworkManager + fortisslvpn can no longer connect after update
Date: Fri, 04 Aug 2023 10:51:42 +0000
Message-ID: <231038.c1665417465@nixpkgs.nixlore.dev>
In-Reply-To: <231038@nixpkgs.nixlore.dev>
References: <231038@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/231038#issuecomment-1665417465
X-GitHub-Login: dminuoso
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > Hi, I've added this to the `configuration.nix`, and issue solved for me. ` environment.etc."ppp/options".text = "ipcp-accept-remote";`
> 
> Hello I've had this in my config ever since this issue came up and it fixed openfortivpn via CLI but not NetworkManager. Can you confirm that this is working in NetworkManager?

~~Can confirm that this workaround works for me with NetworkManager (VPN configured and started via networkmanagerapplet)~~

It only causes NetworkManager to report the tunnel to be opened, but it is non-functional.

There's at least the following error message in my journal

```
Aug 04 12:59:14 asterix pppd[3388]: Can't execute /etc/ppp/ip-up: Permission denied
Aug 04 12:59:14 asterix NetworkManager[3388]: Can't execute /etc/ppp/ip-up: Permission denied

```
