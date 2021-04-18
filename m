From: "fiksn" <fiksn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Amazon-init fails due to OOM - t3a.nano ec2 instance with 512 MB RAM
Date: Sun, 18 Apr 2021 20:00:01 +0000
Message-ID: <119760.c822051583@nixpkgs.nixlore.dev>
In-Reply-To: <119760@nixpkgs.nixlore.dev>
References: <119760@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/119760#issuecomment-822051583
X-GitHub-Login: fiksn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

What I'd do is something like this https://github.com/fiksn/nixpkgs/commit/7cac000e2dddc0e835b5054d9f540c1bc8fa45f8. (Open for improvement suggestions). I feel there should be some test for this, but not sure how to even approach it. Will try to build an AMI using `nix-build . -A config.system.build.amazonImage --argstr system x86_64-linux`.

Edit: Had some trouble with this, nix-build was segfaulting on my machine but I was able to workaround with `GC_DONT_GC=1` as suggested in https://github.com/NixOS/nix/issues/4246#issuecomment-759300553
