From: "wentasah" <wentasah@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Permissions on /var/cache/locatedb prevent mlocate from being used except by root
Date: Thu, 01 Jul 2021 21:19:01 +0000
Message-ID: <128880.c872556906@nixpkgs.nixlore.dev>
In-Reply-To: <128880@nixpkgs.nixlore.dev>
References: <128880@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/128880#issuecomment-872556906
X-GitHub-Login: wentasah
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

For me, mlocate works even when run by non-root users because it is executed via a setgid wrapper:

https://github.com/NixOS/nixpkgs/blob/bc0d605cf19cef46ad2c82b4d2bb931a96b7c275/nixos/modules/misc/locate.nix#L176-L185

My system behaves like this (and I think this is the default):
```console
$ ls -l $(which locate)                                                                                                                                                                                                                                                                                        
-r-x--s--x 1 root mlocate 17688 Jun 30 10:17 /run/wrappers/bin/locate
```

Where is your locate binary?

The wrappers seems to be created in https://github.com/NixOS/nixpkgs/blob/master/nixos/modules/security/wrappers/default.nix, but from the first look, I don't see any way to disable generation of the wrappers. Does your `$PATH` contain `/run/wrappers/bin`?
