From: "tfc" <tfc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/test-driver: fix allow_reboot
Date: Wed, 15 Mar 2023 12:06:25 +0000
Message-ID: <221251.c1469885740@nixpkgs.nixlore.dev>
In-Reply-To: <221251@nixpkgs.nixlore.dev>
References: <221251@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/221251#issuecomment-1469885740
X-GitHub-Login: tfc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I did not find them. There are tests for rebooting with kexec, and there are tests that shutdown and then start the machine again, but I did not find tests that do a proper `reboot`.

There are multiple tests that shut down machines and then start them again. It seems that you care more about the specific action of running the `reboot` command, than having a freshly booted system after doing some changes. Is that correct?

I'm asking, because the code excerpt in the PR description is bleeding implementation details into test scripts. As soon as we have multiple tests doing it like this, these implementation defails (like the `connected` flag) become part of the official interface, and i am not sure if this is a good thing.
