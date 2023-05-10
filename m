From: "tfc" <tfc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos-test-driver: use a unique tmpdir for VDE sockets
Date: Wed, 10 May 2023 08:44:15 +0000
Message-ID: <231032.c1541594293@nixpkgs.nixlore.dev>
In-Reply-To: <231032@nixpkgs.nixlore.dev>
References: <231032@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/231032#issuecomment-1541594293
X-GitHub-Login: tfc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Originally I found this issue when trying to debug some test flakiness on Hydra (for example: [vsftpd](https://hydra.nixos.org/log/9ap6bbxfzd6c8358v9wnrvyzzd35shc8-vm-test-run-vsftpd.drv)) -- as mentioned, I don't understand why it happens there just yet, but the symptoms are similar. I'm fairly convinced that this is not a broken test script but a driver/qemu/vde issue at this point.

Sounds sane. I don't however consider this PR's changes a fix for those but completely orthogonal to those problems.

> While trying to repro locally I ended up encountering this issue. Running the test driver outside of the sandbox should be something that just works out of the box imo, I do it fairly often and it's supposed to be a [supported use case for development](https://nix.dev/tutorials/integration-testing-using-virtual-machines#developing-and-debugging-tests) (via the interactive runner target).

Yes, running the test driver outside of the sandbox interactively *is* a supported use case.
However, if you run multiple of them in parallel and all of them outside the sandbox (which is new to me as a use case because one would work interactively at one test at a time I guess), they should use completely distinct TMP dirs, not only for the vde.ctl sockets.
And that is already supported: You can always set different TMP dirs via an environment variable.
If many people end up needing this, i would suggest to extend the driver script with the functionality of randomizing its TMP dir (even outside the python code. the bash script which calls the python code could do that). If you're the only one who needs this, and only from time to time, then i don't consider it worthy of implementing such a special case.

What do you think?
