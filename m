From: "urbas" <urbas@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Amazon-init fails due to OOM - t3a.nano ec2 instance with 512 MB RAM
Date: Sun, 18 Apr 2021 07:49:24 +0000
Message-ID: <119760.c821949921@nixpkgs.nixlore.dev>
In-Reply-To: <119760@nixpkgs.nixlore.dev>
References: <119760@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/119760#issuecomment-821949921
X-GitHub-Login: urbas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have a similar use case and have hit the same problem.

I am currently working on a slightly different solution though. I'm working on extending the `amazon-init` module so that it'll also support shell scripts in `user-data`.

My current idea is to check whether `user-data` starts with a shebang `#!` line. If so, `amazon-init` would just run that script, if not it'll fall back to the old behaviour.

You can create the swapfile in that script.

Edit: here's the current prototype: https://github.com/urbas/nixpkgs/commit/db5b547b2542d01661ad602b437d88e3c75a8606
