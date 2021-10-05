From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nginx: lua can't run with the current hardening
Date: Tue, 05 Oct 2021 18:12:11 +0000
Message-ID: <140655.c934647864@nixpkgs.nixlore.dev>
In-Reply-To: <140655@nixpkgs.nixlore.dev>
References: <140655@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/140655#issuecomment-934647864
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Can you try allowing w+x, because you are likely relying on JIT.

```
systemd.services.nginx.serviceConfig.MemoryDenyWriteExecute = lib.mkForce false;
```

If that works then the `openresty` package needs to advertise that need according to

```
 MemoryDenyWriteExecute = !(builtins.any (mod: (mod.allowMemoryWriteExecute or false)) cfg.package.modules);
```

If that doesn't help, can you please find out what hardening option is at fault?
