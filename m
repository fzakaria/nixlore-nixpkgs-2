From: "dklementowski" <dklementowski@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: NetworkManager + fortisslvpn can no longer connect after update
Date: Fri, 19 May 2023 08:07:58 +0000
Message-ID: <231038.c1554204086@nixpkgs.nixlore.dev>
In-Reply-To: <231038@nixpkgs.nixlore.dev>
References: <231038@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/231038#issuecomment-1554204086
X-GitHub-Login: dklementowski
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I finally made it to build it with ppp 2.4.9 (it triggered a lot of compilation), but sadly looks like that didn't help

I used such overlay
```
self: super:
{
  ppp = super.ppp.overrideAttrs (old: {
    version = "2.4.9";
    sha256 = "sha256-8+nbqRNfKPLDx+wmuKSkv+BSeG72hKJI4dNqypqeEK4=";
    configureFlags = [
      "--with-openssl=${super.openssl.dev}"
    ];
  });
}
```
And the output
```
kwi 20 15:29:27 BigPC pppd[17805]: pppd 2.4.9 started by root, uid 0
kwi 20 15:29:27 BigPC pppd[17805]: Using interface ppp0
kwi 20 15:29:27 BigPC NetworkManager[17805]: Using interface ppp0
kwi 20 15:29:27 BigPC NetworkManager[17805]: Connect: ppp0 <--> /dev/pts/2
[...]
kwi 20 15:29:29 BigPC NetworkManager[17805]: Can't execute /etc/ppp/ip-up: Permission denied
kwi 20 15:29:29 BigPC pppd[17805]: remote IP address 169.254.2.1
kwi 20 15:29:29 BigPC pppd[17805]: Can't execute /etc/ppp/ip-up: Permission denied
kwi 20 15:29:29 BigPC NetworkManager[17801]: INFO:   Interface ppp0 is UP.
kwi 20 15:29:29 BigPC NetworkManager[17801]: INFO:   Tunnel is up and running.
kwi 20 21:07:48 BigPC NetworkManager[17801]: INFO:   Cancelling threads...
kwi 20 21:07:48 BigPC NetworkManager[17801]: INFO:   Cleanup, joining threads...
kwi 20 21:07:48 BigPC NetworkManager[17801]: INFO:   Setting ppp0 interface down.
kwi 20 21:07:48 BigPC pppd[17805]: Hangup (SIGHUP)
kwi 20 21:07:48 BigPC NetworkManager[17805]: Hangup (SIGHUP)
kwi 20 21:07:48 BigPC NetworkManager[17805]: Modem hangup
kwi 20 21:07:48 BigPC NetworkManager[17805]: Connect time 338.4 minutes.
kwi 20 21:07:48 BigPC NetworkManager[17805]: Sent 986135184 bytes, received 4194691103 bytes.
kwi 20 21:07:48 BigPC NetworkManager[17805]: ioctl(SIOCSIFFLAGS): Operation not permitted (line 2664)
kwi 20 21:07:48 BigPC NetworkManager[17805]: ioctl(SIOCSIFADDR): Operation not permitted (line 2816)
kwi 20 21:07:48 BigPC NetworkManager[17805]: Can't execute /etc/ppp/ip-down: Permission denied
```
I don't know if that can be related to permission denied while accessing /etc/ppp/ip-{up,down}? There were some other differences in the update patch and I didn't reverse everything. I'll leave it like that and try to also roll back NetworkManager fortisslvpn plugin
