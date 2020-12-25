From: "raboof" <raboof@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linux: provide a pre-made kernel signing key
Date: Fri, 25 Dec 2020 08:48:43 +0000
Message-ID: <107524.c751211655@nixpkgs.nixlore.dev>
In-Reply-To: <107524@nixpkgs.nixlore.dev>
References: <107524@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/107524#issuecomment-751211655
X-GitHub-Login: raboof
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Note: This does not improve or worsen kernel security since we don't enforce signatures

I don't think this is *strictly* speaking true, in theory: we enable SECURITY_LOCKDOWN_LSM by default, and users could be doing "echo 'confidentiality' > /sys/kernel/security/lockdown". Without this PR, this would protect against loading malicious kernel modules. With this PR, it would no longer protect against it, since the attacker could use the private key from the repo to sign their malicious modules.

That said, I think it is also somewhat unlikely people are actually using SECURITY_LOCKDOWN_LSM. Specifically, I think people are unlikely to use SECURITY_LOCKDOWN_LSM on 'regular' NixOS machines: since this feature is intended to protect you even when the attacker has gained root, I think this is a feature you would use on machines where you don't build new kernels on the machine itself, but you'd generate images with something like nixos-generators. In that context you'd probably want to edit your kernel config to only ship the modules you want to be available (and possibly use `SECURITY_LOCKDOWN_LSM` to protect against loading others, with a private key that doesn't leave the machine that builds images), or indeed just `CONFIG_MODULE=n` them.

Given this, I think it would be better to disable `MODULE_SIG` and `SECURITY_LOCKDOWN_LSM` by default, instead of including a "publicly-known private key" in the repo. I suspect there will be few users actually using the `SECURITY_LOCKDOWN_LSM` features, and for those who do want it, we can document how to lock down things even better when using Nix. Including a "publicly-known private key" would be surprising for those users, and because of that a dangerous default.
