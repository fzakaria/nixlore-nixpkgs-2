From: "ElvishJerricco" <ElvishJerricco@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/users-groups: move home dir creation to systemd tmpfiles
Date: Thu, 30 Mar 2023 19:00:44 +0000
Message-ID: <223932.r1365744833@nixpkgs.nixlore.dev>
In-Reply-To: <223932@nixpkgs.nixlore.dev>
References: <223932@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/223932#pullrequestreview-1365744833
X-GitHub-Login: ElvishJerricco
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

I don't think I like having one unit per user like this. Seems very cluttered.

I was looking at `systemd-sysusers`, hoping it had something for automatic home directory creation that we could use for inspiration, and the man page for `sysusers.d` says this:

> systemd-sysusers only sets the home directory record in the user database. To actually create the directory, consider adding a corresponding [tmpfiles.d(5)](https://www.man7.org/linux/man-pages/man5/tmpfiles.d.5.html) fragment.

I wonder if a tmpfiles thing is correct here? Sounds odd given the "tmp" in the name, but I think would get the job done.
