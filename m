From: "risicle" <risicle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] redis: 6.2.6 -> 7.0.0
Date: Sun, 01 May 2022 17:25:37 +0000
Message-ID: <171118.c1114291830@nixpkgs.nixlore.dev>
In-Reply-To: <171118@nixpkgs.nixlore.dev>
References: <171118@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/171118#issuecomment-1114291830
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

If I set the concurrency to 1 it suggests the problem is in https://github.com/redis/redis/blob/46ec6ad98e6d118bd98a447dcd2307e80bb0fcd6/tests/integration/aof-multi-part.tcl#L776

```
[ok]: Make sure aof manifest appendonly.aof.manifest not in aof directory (0 ms)
[err]: AOF enable will create manifest file in tests/integration/aof-multi-part.tcl
load_handler(s) still connected after too long time.
[err]: AOF multiple rewrite failures will open multiple INCR AOFs in tests/integration/aof-multi-part.tcl
load_handler(s) still connected after too long time.
```
