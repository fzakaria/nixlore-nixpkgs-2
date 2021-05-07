From: "joedevivo" <joedevivo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Fixes ssm-agent for 21.05
Date: Fri, 07 May 2021 00:01:56 +0000
Message-ID: <121758.c833956785@nixpkgs.nixlore.dev>
In-Reply-To: <121758@nixpkgs.nixlore.dev>
References: <121758@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/121758#issuecomment-833956785
X-GitHub-Login: joedevivo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No worries. I wasn't actively avoiding the module, but I was developing the fix on an Ubuntu machine, and it occurred to me that the package as is won't work on any distro without being able to find those templates. I think your proposed change would work for NixOS, but the package won't work on Ubuntu out of the box.

We can either say this is for NixOS only and rework the PR how you suggest, or leave it as is and say it'll work on any distro, but there's no overriding the configuration.

There could be a third option, but here's where I first say that I'm no expert and am just kind of guessing this sounds possible...

In the nixos module, we could override the package to not replace the `/etc/amazon/ssm` path and copy those default templates via environment.etc, with config options to override those templates. If I'm missing something here, feel free to call it out.

Which path do you think we should take here?
