From: "leonardp" <leonardp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] phppgadmin: init at 7.13.0; nixos/phppgadmin: added phppgadmin module using php-fpm and nginx
Date: Tue, 19 Oct 2021 07:16:41 +0000
Message-ID: <115328.c946431457@nixpkgs.nixlore.dev>
In-Reply-To: <115328@nixpkgs.nixlore.dev>
References: <115328@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/115328#issuecomment-946431457
X-GitHub-Login: leonardp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

That is exactly what I meant!
`s/mkDefault/mkForce/g` in my last comment.
See e.g.: https://github.com/NixOS/nixpkgs/blob/master/nixos/modules/services/web-apps/fluidd.nix#L44

In case I just delete mkForce it errors with
```
error: The option `services.nginx.virtualHosts.phppgadmin.root` is defined both null and not null, in `/etc/nixos/modules/phppgadmin.nix' and `/etc/nixos/modules/phppgadmin.nix'.
```
When doing a recursiveUpdate It always gets overwritten with `null` if the end-user doesn't set the correct path.

I have now replaced the `mkForce` with a `mkOverride 10`, which doesn't really change the behaviour but is the best I could come up with.
