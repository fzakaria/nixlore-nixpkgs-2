From: "bryanasdev000" <bryanasdev000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/zfs: introduce option to control hibernation
Date: Mon, 24 Oct 2022 08:25:46 +0000
Message-ID: <171680.c1288627198@nixpkgs.nixlore.dev>
In-Reply-To: <171680@nixpkgs.nixlore.dev>
References: <171680@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/171680#issuecomment-1288627198
X-GitHub-Login: bryanasdev000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> This would make the explicit `["nohibernate"]` in my config redundant.

Indeed, since now, `boot.zfs.allowHibernation` will be setting this for you.

I think that's the nice and easy way, since we allow the user to opt-in if desired.

My first implementation probably would need a `mkForce`or similar, probably messing with any other module that does append to `boot.kernelParams` which will break things for the end user that will need to map the necessary kernel parameters for its system to work.
