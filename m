From: "samueldr" <samueldr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: option boot.loader.grub.memtest86.enable not taking effect for iso image builds
Date: Mon, 06 Sep 2021 18:17:16 +0000
Message-ID: <136891.c913800063@nixpkgs.nixlore.dev>
In-Reply-To: <136891@nixpkgs.nixlore.dev>
References: <136891@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/136891#issuecomment-913800063
X-GitHub-Login: samueldr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The NixOS iso installer does not use the modules system's GRUB generator (or any other) for the boot files.

I'm not saying your issue is invalid, I'm saying this is the reason.

To *automatically* make use of anything provided by those modules, the iso image building would need to be revamped to re-use the tooling provided in the modules system, *and* the tooling in the modules system would need to be reworked to work better for "non system" use cases.
