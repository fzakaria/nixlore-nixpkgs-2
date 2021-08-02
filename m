From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gitlab: 14.1.0 -> 14.1.1
Date: Mon, 02 Aug 2021 21:46:43 +0000
Message-ID: <131952.c891355823@nixpkgs.nixlore.dev>
In-Reply-To: <131952@nixpkgs.nixlore.dev>
References: <131952@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/131952#issuecomment-891355823
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I ran the tests on an EPYC 7502 32-Core Processor, but it fails, being unable to reach the gitaly unix socket:
```
gitlab # [   51.878745] gitaly[1299]: time="2021-08-02T21:44:56Z" level=warning msg="[core] grpc: addrConn.createTransport failed to connect to {/tmp/gitaly-internal751169466/ruby.0 /tmp/gitaly-internal751169466/ruby.0 <nil> 0 <nil>}. Err: connection error: desc = \"transport: Error while dialing dial unix /tmp/gitaly-internal751169466/ruby.0: connect: no such file or directory\". Reconnecting..." pid=1299 system=system
gitlab # [   51.894352] gitaly[1299]: time="2021-08-02T21:44:56Z" level=warning msg="[core] grpc: addrConn.createTransport failed to connect to {/tmp/gitaly-internal751169466/ruby.1 /tmp/gitaly-internal751169466/ruby.1 <nil> 0 <nil>}. Err: connection error: desc = \"transport: Error while dialing dial unix /tmp/gitaly-internal751169466/ruby.1: connect: no such file or directory\". Reconnecting..." pid=1299 system=system
gitlab # [   66.894312] gitaly[1299]: time="2021-08-02T21:45:11Z" level=warning msg="[core] grpc: addrConn.createTransport failed to connect to {/tmp/gitaly-internal751169466/ruby.0 /tmp/gitaly-internal751169466/ruby.0 <nil> 0 <nil>}. Err: connection error: desc = \"transport: Error while dialing dial unix /tmp/gitaly-internal751169466/ruby.0: connect: no such file or directory\". Reconnecting..." pid=1299 system=system
gitlab # [   66.913544] gitaly[1299]: time="2021-08-02T21:45:11Z" level=warning msg="[core] grpc: addrConn.createTransport failed to connect to {/tmp/gitaly-internal751169466/ruby.1 /tmp/gitaly-internal751169466/ruby.1 <nil> 0 <nil>}. Err: connection error: desc = \"transport: Error while dialing dial unix /tmp/gitaly-internal751169466/ruby.1: connect: no such file or directory\". Reconnecting..." pid=1299 system=system
gitlab # [   76.673333] dovecot[877]: imap-login: Login: user=<alice>, method=PLAIN, rip=::1, lip=::1, mpid=1531, secured, session=<pmFhfJrIPpAAAAAAAAAAAAAAAAAAAAAB>
```
