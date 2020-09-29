From: "primeos" <primeos@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: sshfs: failed to exec fusermount3: No such file or directory
Date: Tue, 29 Sep 2020 09:52:19 +0000
Message-ID: <99044.c700596439@nixpkgs.nixlore.dev>
In-Reply-To: <99044@nixpkgs.nixlore.dev>
References: <99044@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/99044#issuecomment-700596439
X-GitHub-Login: primeos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> And I have `fusermount` just not `fusermount3` apparently.

It should work then if you have `fuse3` installed: https://packages.ubuntu.com/focal/amd64/fuse3/filelist

> Either to have FUSE installed as a dependency

Unfortunately we cannot do this outside of NixOS. The library will be installed as a dependency but `fusermount3` must be a suid binary (which Nix cannot install for security reasons) and the `fuse` kernel module needs to be installed/loaded as well (will provide `/dev/fuse`).

> or an error message to be presented if that's not possible on non-NixOS systems.

That would be nice. But AFAIK we don't have a (good) mechanism for that. So unfortunately I don't think we can improve this situation.
