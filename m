From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] dockerTools.fakeNss: init
Date: Wed, 02 Dec 2020 14:04:50 +0000
Message-ID: <105685.c737249964@nixpkgs.nixlore.dev>
In-Reply-To: <105685@nixpkgs.nixlore.dev>
References: <105685@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/105685#issuecomment-737249964
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> This seems overly specific for the NGINX use case. Why don't we just run the `shadowSetup` (slightly modified so the root dir can be set to `$out`) in a `runCommand` and use that as additional layer image? That would probably give a more general solution to this problem.

`shadowSetup` runs at container runtime IIRC.  I can understand people might want to keep a mutable /etc/{passwd,group}, but for static usecases, I'd prefer to use `fakeNss`.

`fakeNss` itself is generally valid for all applications that rely on nss lookups at runtime - nginx is just an example.

I included an empty `/var/empty` in the `dockerTools.fakeNss` output, and introduced `dockerTools.binSh`, which provides `bin/sh`, like on NixOS, but kept it in separate derivations, so if one does not want bash in the container it's still possible.
