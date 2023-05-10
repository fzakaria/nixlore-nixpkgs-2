From: "delroth" <delroth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos-test-driver: use a unique tmpdir for VDE sockets
Date: Wed, 10 May 2023 08:36:05 +0000
Message-ID: <231032.c1541581942@nixpkgs.nixlore.dev>
In-Reply-To: <231032@nixpkgs.nixlore.dev>
References: <231032@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/231032#issuecomment-1541581942
X-GitHub-Login: delroth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> This should not happen at all in the nix sandbox, you're right.
> 
> Plz help me understand your usecase... are you building the driver of multiple tests and execute them in parallel outside the sandbox, by running the built driver script in your local terminal?

Originally I found this issue when trying to debug some test flakiness on Hydra (for example: [vsftpd](https://hydra.nixos.org/log/9ap6bbxfzd6c8358v9wnrvyzzd35shc8-vm-test-run-vsftpd.drv)) -- as mentioned, I don't understand why it happens there just yet, but the symptoms are similar. I'm fairly convinced that this is not a broken test script but a driver/qemu/vde issue at this point.

While trying to repro locally I ended up encountering this issue. Running the test driver outside of the sandbox should be something that just works out of the box imo, I do it fairly often and it's supposed to be a [supported use case for development](https://nix.dev/tutorials/integration-testing-using-virtual-machines#developing-and-debugging-tests) (via the interactive runner target).
