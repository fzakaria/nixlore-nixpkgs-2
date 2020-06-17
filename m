From: "picnoir" <picnoir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] test-driver.py: randomize VM tmp state dir name
Date: Wed, 17 Jun 2020 12:49:50 +0000
Message-ID: <90663.c645353401@nixpkgs.nixlore.dev>
In-Reply-To: <90663@nixpkgs.nixlore.dev>
References: <90663@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/90663#issuecomment-645353401
X-GitHub-Login: picnoir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Personally I would just add a warning like using existing state directory /tmp/vm-state-bla. That should alert interactive users that they're reusing an existing VM. IMHO that's better than silently filling up the disk with virtual machine images.

Stdout gets flooded by the VMs boot sequence when starting up the test driver. I'm not sure I'd notice such a warning. On top of that I'm generally more in enclined to prevent people from using a footgun altogether rather than warn them they're about to use a footgun.

> IMHO that's better than silently filling up the disk with virtual machine images.

That's a fair point!

I could add a `--impure` flag to this PR allowing you to keep the state after the VM run (ie. the current behavior). On a default run, we could erase the VM state altogether to prevent /tmp to get unnecessarily filled.

^ Does that sound like a fair middle-ground to you? Would you be up to merge such PR?
