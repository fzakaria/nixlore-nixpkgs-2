From: "ju1m" <ju1m@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/dnscrypt-proxy2: more service hardening
Date: Sun, 21 Feb 2021 03:51:59 +0000
Message-ID: <108238.c782791477@nixpkgs.nixlore.dev>
In-Reply-To: <108238@nixpkgs.nixlore.dev>
References: <108238@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/108238#issuecomment-782791477
X-GitHub-Login: ju1m
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

AFAIU `@sync` is required when setting a (working) `cache_file` :
```
sources.public-resolvers = { 
  urls = [ "https://raw.githubusercontent.com/DNSCrypt/dnscrypt-resolvers/master/v3/public-resolvers.md" ];  
  minisign_key = "RWQf6LRCGA9i53mlYecO4IzT51TGPpvWucNSCh1CBM0QTaLn73Y7GFO3";
  cache_file = "/var/lib/dnscrypt-proxy/public-resolvers.md";
};
```
By default `cache_file` points to the read-only `/nix/store/` effectively disabling the cache.
But when it is set at a writable path, `dnscrypt-proxy2.service` is killed at startup (likely leaving the system without any working DNS):
```
dnscrypt-proxy2.service: Main process exited, code=killed, status=31/SYS
```

Ensuing coredump confirms `~@sync` is causing the `SIGSYS`:
```
$ sudo coredumpctl debug 4495
[...]
(gdb) bt 2
#0  0x00000000004ba2fb in syscall.Syscall ()
#1  0x00000000004b77c5 in syscall.Fsync ()
```
