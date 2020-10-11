From: "nh2" <nh2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Redis: listen on localhost by default
Date: Sun, 11 Oct 2020 00:57:40 +0000
Message-ID: <100192@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/100192
X-GitHub-Login: nh2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The redis service module listens on all interfaces by default (I found it via [simple-nixos-mailserver](https://gitlab.com/simple-nixos-mailserver/nixos-mailserver) which inherits nixpkgs' default):

https://github.com/NixOS/nixpkgs/blob/10acf9ae002563b1bc6519eb50a4d65c6c684e98/nixos/modules/services/databases/redis.nix#L88-L93

I think that is bad, because that is an insecure configuration. Because many people get owned by that, Redis has a protection against it; without further configuration, connecting to the listening port via TCP, it outputs:

> -DENIED Redis is running in protected mode because protected mode is enabled, no bind address was specified, no authentication password is requested to clients. In this mode connections are only accepted from the loopback interface. If you want to connect from external computers to Redis you may adopt one of the following solutions: 1) Just disable protected mode sending the command 'CONFIG SET protected-mode no' from the loopback interface by connecting to Redis from the same host the server is running, however MAKE SURE Redis is not publicly accessible from internet if you do so. Use CONFIG REWRITE to make this change permanent. 2) Alternatively you can just disable the protected mode by editing the Redis configuration file, and setting the protected mode option to 'no', and then restarting the server. 3) If you started the server manually just for testing, restart it with the '--protected-mode no' option. 4) Setup a bind address or an authentication password. NOTE: You only need to do one of the above things in order for the server to start accepting connections from the outside.

But it's still listening on the port.

This has been that way for 7 yeas since the module was added in https://github.com/NixOS/nixpkgs/commit/6b4d76c2c217a706baf8006b7f1b3f38049b7a52 by @zefhemel.

I think many NixOS modules that define services which are usually used unauthenticated by now make them only listen to `127.0.0.1` by default.

So I think we should do that with the `redis` module as well.

---

CC recent service module committers @Mic92 @JJJollyjim @flokli @peti @bjornfor @polynomial @offlinehacker 

CC `simple-nixos-mailserver` contributors @r-raymond @phdoerfler @nlewo @eqyiel

---
GitHub: https://github.com/NixOS/nixpkgs/issues/100192
