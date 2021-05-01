From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/radicale: add settings option
Date: Sat, 01 May 2021 12:22:39 +0000
Message-ID: <120440.c830624243@nixpkgs.nixlore.dev>
In-Reply-To: <120440@nixpkgs.nixlore.dev>
References: <120440@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/120440#issuecomment-830624243
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > > `DevicePolicy=strict` might make sense
> > 
> > 
> > Doesn't work. Radicale definitely needs `/dev/random` or something.
> 
> Then you can add that to `DeviceAllow=`

That's what I did. Turns out is uses syscalls so no `dev/urandom` needed.
However, I'm surprised that `/dev/null` is not needed (and I even added a hook to the test): https://github.com/Kozea/Radicale/blob/3.0.6/radicale/storage/multifilesystem/lock.py#L60-L62
