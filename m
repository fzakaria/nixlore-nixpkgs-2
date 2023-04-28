From: "bobby285271" <bobby285271@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Update request: tracker-miners 3.5.1
Date: Fri, 28 Apr 2023 12:21:15 +0000
Message-ID: <228639.c1527484845@nixpkgs.nixlore.dev>
In-Reply-To: <228639@nixpkgs.nixlore.dev>
References: <228639@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/228639#issuecomment-1527484845
X-GitHub-Login: bobby285271
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I saved the program as a separate `test.c` and compiled & ran with `gcc test.c && ./a.out` as root user and it exits with 1 for me as well. `uname -a` says I am on 6.3.0. I use btrfs so `btrfs subvolume list /` as root runs fine for me (if that matters).

Hmmm then this is weird since it sounds like `BTRFS_IOC_INO_LOOKUP` is introduced [very early](https://github.com/torvalds/linux/commit/ac8e9819d71f907a0532b01b22c26b56bbbcbd21) (is this the correct place to check such info?). But later I found in [Fedora rawhide's build log](https://kojipkgs.fedoraproject.org/work/tasks/1140/100421140/build.log) the BTRFS subvolumes feature is disabled as well :thinking: 

Edit: Looks like the fedora link is broken, [here is a new one](https://kojipkgs.fedoraproject.org//packages/tracker-miners/3.5.2/1.fc38/data/logs/x86_64/build.log)
