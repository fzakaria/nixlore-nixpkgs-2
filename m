From: "lelgenio" <lelgenio@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: systemd 254: systemd-vconsole-setup fails in stage 1
Date: Thu, 28 Mar 2024 02:50:58 +0000
Message-ID: <257904.c2024304441@nixpkgs.nixlore.dev>
In-Reply-To: <257904@nixpkgs.nixlore.dev>
References: <257904@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/257904#issuecomment-2024304441
X-GitHub-Login: lelgenio
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

In my opinion the correct solution to this problem is setting the default value of `earlySetup` to be `boot.initrd.systemd.enable`, then adding an assertion, that if `boot.initrd.systemd.enable` then `earlySetup` must be true.

This would mean people not using `boot.initrd.systemd.enable` would still retain the previous behavior, being able to toggle `earlySetup`.
But people using `boot.initrd.systemd.enable` would get the correct behavior by default and also not be able to setup their console incorrectly.

Previously there was an assertion that `earlySetup` required `boot.initrd.systemd.enable` to be false, but that was not correct at all.
