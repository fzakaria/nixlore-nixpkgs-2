From: "blaggacao" <blaggacao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/test-driver: normalize the python entrypoint
Date: Sun, 08 Aug 2021 23:15:54 +0000
Message-ID: <125979.c894871042@nixpkgs.nixlore.dev>
In-Reply-To: <125979@nixpkgs.nixlore.dev>
References: <125979@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/125979#issuecomment-894871042
X-GitHub-Login: blaggacao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm not really understanding the use case of `nixos-build-vms` and I just discovered it.

the only place, where the 'old' entrypoint seems referenced is on the manpage?

> be started by executing the <filename>bin/run-vms</filename> shell script

That seems outdated reference, anyway. So it probably would be best if `nixos-build-vms` could do a wrapper `bin/run-vms` that invokes the testing endpoint with the `--interactive` flag?

I'd be nice if we can keep the narrower in api-surfacer for this general testing entry point, here. The respective docs also gained clarity and the overall UX of the testing instrumentation improved.
