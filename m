From: "tejing1" <tejing1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Activation script breaks bind mounted files
Date: Thu, 09 Nov 2023 03:46:57 +0000
Message-ID: <247065.c1803118249@nixpkgs.nixlore.dev>
In-Reply-To: <247065@nixpkgs.nixlore.dev>
References: <247065@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/247065#issuecomment-1803118249
X-GitHub-Login: tejing1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've been brainstorming potentially clean solutions to this. Here are few, some of which probably don't work because of permission issues around user namespaces I don't know about, or requirements of pressure-vessel I don't know about:
- Use an overlayfs to put a tmpfs on top of a bind mount of the host's `/etc`, and fill the upper tmpfs from the fhsenv.
- Bind mount the host's `/etc` directly as `/etc`, then bind in extra files and directories from the fhsenv on top of that.
- Mount the host's `/etc` somewhere else in the container, then fill the container's `/etc` with symlinks, some of which point to the mount, and some of which point to the fhsenv
- Incomplete solution, but a significant improvement: Make activation replace files less often. We can avoid overwriting files with identical copies of themselves, at the very least, without losing any atomicity. That alone would vastly reduce the annoyance of this issue.

In short, testing is needed. I've got other things going on, but I'll probably get to doing some before too long.
