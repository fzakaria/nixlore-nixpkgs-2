From: "arianvp" <arianvp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/systemd: make services with DynamicUser depend on nscd
Date: Mon, 07 Dec 2020 21:39:59 +0000
Message-ID: <105354.c740196197@nixpkgs.nixlore.dev>
In-Reply-To: <105354@nixpkgs.nixlore.dev>
References: <105354@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/105354#issuecomment-740196197
X-GitHub-Login: arianvp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is what I proposed originally and personally I think combined with making `nscd` an early-boot service (order before `sysinit.target`) it would solve all the issues.

> For now; perhaps we should make sure in our activation script that nscd is always restarted before any other services; instead of adding this direct dependency everywhere? It's also not a very attractive solution. I wish systemd would just be able to do the right thing for us here.

But @flokli and @symphorien seem to disagree it's the right approach.

I still think it's the better approach though. The direct dependency on `nscd.service` feels wrong to me because `nscd` will always be started up early enough if we have it ordered before `sysinit.target` .    that `systemctl stop/start` does not take into account those indirect dependencies is a shame; but it's a bug in systemd and/or our activation script; not in the systemd units.

I'm ok with making this change to `switch-to-configuration.pl` combined with the above-mentioned patch to add `nscd` to `sysinit.target`
