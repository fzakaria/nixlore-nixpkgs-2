From: "jsoo1" <jsoo1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/users-groups: move home dir creation to systemd tmpfiles
Date: Thu, 30 Mar 2023 21:16:20 +0000
Message-ID: <223932.c1490973658@nixpkgs.nixlore.dev>
In-Reply-To: <223932@nixpkgs.nixlore.dev>
References: <223932@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/223932#issuecomment-1490973658
X-GitHub-Login: jsoo1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I don't think I like having one unit per user like this. Seems very cluttered.
> 
> I was looking at `systemd-sysusers`, hoping it had something for automatic home directory creation that we could use for inspiration, and the man page for `sysusers.d` says this:
> 
> > systemd-sysusers only sets the home directory record in the user database. To actually create the directory, consider adding a corresponding [tmpfiles.d(5)](https://www.man7.org/linux/man-pages/man5/tmpfiles.d.5.html) fragment.
> 
> I wonder if a tmpfiles thing is correct here? Sounds odd given the "tmp" in the name, but I think would get the job done.

Ah right. `tmpfiles` was mentioned in the issue. I am not sure how that would be accomplished. Do you have an example to point me to?

edit: after some perusal of the manpage, I am also concerned about the "volatile" description of the files meant to be managed by `tmpfiles.d`.
