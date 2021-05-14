From: "karolchmist" <karolchmist@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] v2ray: 4.37.3 -> 4.38.3
Date: Fri, 14 May 2021 06:10:41 +0000
Message-ID: <121500.c841032996@nixpkgs.nixlore.dev>
In-Reply-To: <121500@nixpkgs.nixlore.dev>
References: <121500@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/121500#issuecomment-841032996
X-GitHub-Login: karolchmist
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @karolchmist
> 
> > Not sure how to test it more.
> 
> There is a test `v2ray.tests.simple-vmess-proxy-test` which covers a common use case. When it builds, it should work.

Nice, it worked :+1: Some last lines:

```
machine: waiting for TCP port 80
machine # Connection to localhost (::1) 80 port [tcp/http] succeeded!
(0.10 seconds)
machine: waiting for TCP port 1080
machine # Connection to localhost (127.0.0.1) 1080 port [tcp/socks] succeeded!
(0.02 seconds)
machine: must succeed: curl --fail --max-time 10 --proxy http://localhost:1080 http://localhost
machine # [    6.911231] v2ray-start[760]: 2021/05/14 06:08:52 [Warning] proxy/vmess/encoding: Critical Warning: potentially invalid user: a non VMessAEAD connection is received. From 2022 Jan 1st, this kind of connection will be rejected by default. You should update or replace your client software now. This message will not be shown for further violation on this inbound.
(0.08 seconds)
(7.43 seconds)
test script finished in 7.53s
cleaning up
killing machine (pid 10)
(0.00 seconds)
/nix/store/2qpzvpdp1mp51zxqxiwjmq0hy69igzr4-vm-test-run-v2ray
```
