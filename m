From: "asymmetric" <asymmetric@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/qemu-vm: allow overriding networkingOptions
Date: Mon, 04 Apr 2022 12:53:04 +0000
Message-ID: <167064.c1087516635@nixpkgs.nixlore.dev>
In-Reply-To: <167064@nixpkgs.nixlore.dev>
References: <167064@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/167064#issuecomment-1087516635
X-GitHub-Login: asymmetric
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> changing networkingOptions easily brings unintended consequences

What unintended consequences are you thinking of? I can e.g. see how overriding `networkingOptions` (either in this PR or with `mkForce`) also renders `forwardPorts` useless. But this seems to be a consequence of the tight coupling of these two options.

Are there other benefits to this hard-coding than facilitating `forwardPorts`?

> mandating a lib.mkForce make you think twice.

But do you think that using a different network backend than (the extremely limited) `user` one should require a call to `mkForce`?

IMO we should at the very least document that the user backend is hardcoded into the module, and how to override it with `mkForce`.
