From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: git: Bad configuration option: gssapikexalgorithms (on Fedora)
Date: Fri, 18 Feb 2022 04:37:34 +0000
Message-ID: <160527.c1043872968@nixpkgs.nixlore.dev>
In-Reply-To: <160527@nixpkgs.nixlore.dev>
References: <160527@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/160527#issuecomment-1043872968
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

i grepped the source of git and openssh but found nothing so i grepped the [fedora openssh rpm](https://src.fedoraproject.org/rpms/openssh/tree/rawhide)  and found that there's couple of patches that add `GSSAPIKexAlgorithms` (just search `gssapi` on the rpm page)

also searched the issues for `GSSAPIKexAlgorithms` https://github.com/NixOS/nixpkgs/issues/58132#issuecomment-765731511

 `export GIT_SSH="/usr/bin/ssh"` please try adding this line to your shell's rc and relogging and testing if it works
