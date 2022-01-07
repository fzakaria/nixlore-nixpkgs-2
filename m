From: "marijanp" <marijanp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/test-driver: "bare" driver crashes when $out env var is not a writable directory
Date: Fri, 07 Jan 2022 10:22:28 +0000
Message-ID: <153766.c1007295433@nixpkgs.nixlore.dev>
In-Reply-To: <153766@nixpkgs.nixlore.dev>
References: <153766@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/153766#issuecomment-1007295433
X-GitHub-Login: marijanp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Synthetica9 I used the nixos/tests/yabar.nix test as a base for reproducing this and added a copy_from_vm call, similar to the test you wrote in your pull-request. I couldn't reproduce the error. Now I'm going to checkout your branch and run your test...

EDIT:
Now I can reproduce, I missed that you built the driver and then you ran it. When you just run nix-build . -A nixosTests.test everything works fine in a nix-shell.
Now the problem doesn't only occur inside a nix-shell, but also outside of it, where the `out` environment-variable may not even be set. As a solution we could get rid of using the out environment-variable and introduce a command-line parameter --output-dir. When the test-driver is called in [runTests](https://github.com/NixOS/nixpkgs/blob/b6bf1ca717b0ead86769102c2e94d591cc45ee9b/nixos/lib/testing-python.nix#L33) we could pass in --output-dir $out
