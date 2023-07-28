From: "dcarosone" <dcarosone@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `/run/wrappers` not mounted when `boot.initrd.systemd.enable = true`
Date: Fri, 28 Jul 2023 02:29:49 +0000
Message-ID: <244737.c1654885069@nixpkgs.nixlore.dev>
In-Reply-To: <244737@nixpkgs.nixlore.dev>
References: <244737@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/244737#issuecomment-1654885069
X-GitHub-Login: dcarosone
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yeah, without the bpool service, there's no chain of 'required' all the way from settle to `local-fs.target`, so (if I understand the above correctly) if that gets killed it no longer cascades to `run-wrappers.mount`or others also getting killed.

So I think the fix is to break that cascade at the start, rather than rely on the accident of no other pools being in the chain.
