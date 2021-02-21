From: "happysalada" <happysalada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vector: fix tests
Date: Sun, 21 Feb 2021 01:23:51 +0000
Message-ID: <113849.c782777070@nixpkgs.nixlore.dev>
In-Reply-To: <113849@nixpkgs.nixlore.dev>
References: <113849@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/113849#issuecomment-782777070
X-GitHub-Login: happysalada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hmm, I have a failure on darwin

```
error: --- Error --- nix-daemon
builder for '/nix/store/8bhygk3si8fkbmfhdxvjxvycasvgdjrg-vector-0.10.0.drv' failed with exit code 101; last 10 log lines:
   right: `Log(LogEvent { fields: {"appname": Bytes(b"root"), "facility": Bytes(b"user"), "host": Bytes(b"74794bfb6795"), "hostname": Bytes(b"74794bfb6795"), "message": Bytes(b"i am foobar"), "procid": Integer(8539), "severity": Bytes(b"notice"), "source_type": Bytes(b"syslog"), "timestamp": Timestamp(2020-02-13T20:07:26Z)} })`', src/sources/syslog.rs:584:9


  failures:
      sources::syslog::test::rsyslog_omfwd_tcp_default
      sources::syslog::test::syslog_ng_default_network

  test result: FAILED(B. 648 passed; 2 failed; 1 ignored; 0 measured; 0 filtered out
```

It's weird, it's the same failure as on hydra. Your patch should have fixed it.
There is something missing.
I'm available to re-test anytime you need. However I'm involved in another PR at the moment and will only have proper time to dedicate to this after it's merged.
