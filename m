From: "leotaku" <leotaku@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: netdata: cloud connection issues
Date: Fri, 18 Jun 2021 16:44:07 +0000
Message-ID: <127375.c864159651@nixpkgs.nixlore.dev>
In-Reply-To: <127375@nixpkgs.nixlore.dev>
References: <127375@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/127375#issuecomment-864159651
X-GitHub-Login: leotaku
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yeah, I've got some of those patches on a local checkout, just never got to integrating them upstream.

>  patch claim script so that it finds openssl and netdatacli

Yeah, I have that patch, will create a PR soon.

>  patch netdatacli so it uses the right socket

I've managed to fix this issue by unsetting the `PrivateTmp` option of the Netdata systemd service. Should be an easy fix as long as nobody insists on Netdata having to use a private temp folder.

>  make sure /var/lib/netdata/cloud.d/private.pem is readable by netdata

I am pretty sure the `netdata-claim.sh` script ensures this is the case anyways.

>  make netdata log to journalctl via stdout/stderr instead of /var/log

This already seems to be the case on all of my machines. Could you maybe check if your Netdata configuration contains the following lines? You should be able to access your current configuration at `http://your-netdata-endpoint.example.com/netdata.conf`.

```
access log = syslog
debug log = syslog
error log = syslog
```
