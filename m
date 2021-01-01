From: "minijackson" <minijackson@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Shiori systemd service fails - `cannot set up thread-local storage: cannot set %fs base address for thread-local storage`
Date: Fri, 01 Jan 2021 19:56:53 +0000
Message-ID: <108146.c753374634@nixpkgs.nixlore.dev>
In-Reply-To: <108146@nixpkgs.nixlore.dev>
References: <108146@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/108146#issuecomment-753374634
X-GitHub-Login: minijackson
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I managed to reprodruce it using the nixos test, and bisected it. It seems that commit 22148780509c003bf5288bba093051a50e738ce9 broke the shiori service.

The solution seems simple: removing the `~@process` and "`~@ipc` system call filters seems to make it work again. (sorry for the unwanted mentions due to GitHub formatting...)

I am not sure why it broke, since doing `systemd-analyze syscall-filter "@ipc" "@process"` doesn't seem to have any meaningful differences between master, and what is on my server.

Reading the [libseccomp changelog](https://github.com/seccomp/libseccomp/releases/tag/v2.5.1) also makes me think that there shouldn't be anything that is affecting us...

But anyway, it seems that we have a fix, so I'll make a PR.
