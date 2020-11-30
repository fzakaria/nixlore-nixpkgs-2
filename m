From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/systemd: make services with DynamicUser depend on nscd
Date: Mon, 30 Nov 2020 08:31:08 +0000
Message-ID: <105354.c735637242@nixpkgs.nixlore.dev>
In-Reply-To: <105354@nixpkgs.nixlore.dev>
References: <105354@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/105354#issuecomment-735637242
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Note that also from the docs of `nss-user-lookup.target`
> 
> > system users and groups are required to be resolvable during earliest boot already, and hence do not need any special ordering against this target.
> 
> I don't think this is the case at the moment so this is really an _us_ bug. I suggest starting nscd during early boot (WantedBy=sysinit.target , Default dependencies=no) . DynamicUsers are system users and per systemds contract they should be resolvable as soon as sysinit.target is reached which is currently not the case.
> 

I think this problem also appears when nscd is restarted. So we would need not to restart it.

> This basically has the same effect as what this PR is doing but a bit more elegantly. I'm thus in favor of this PR- with some tweaks.
> 
> nss-lookup.target really is meant for things like ldap and friends. And specifically only for non-system users.
> 
> When you have a named DynamicUser in a Systemd service it should immediately be usable .that's the contract Systemd provides and that we break.
