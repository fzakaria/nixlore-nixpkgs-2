From: "ElvishJerricco" <ElvishJerricco@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/users-groups: move home dir creation to systemd tmpfiles
Date: Thu, 30 Mar 2023 22:24:33 +0000
Message-ID: <223932.c1491045728@nixpkgs.nixlore.dev>
In-Reply-To: <223932@nixpkgs.nixlore.dev>
References: <223932@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/223932#issuecomment-1491045728
X-GitHub-Login: ElvishJerricco
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Another question: does local-fs.target complete after network file systems? What if a home directory is on nfs?

Oh that's an interesting question. It looks like `remote-fs.target` is ordered before only `multi-user.target` in `man bootup`.... and it looks like NixOS doesn't even honor that:

```
$ systemctl list-dependencies --before remote-fs.target
remote-fs.target
○ ├─libvirtd.service
● ├─systemd-user-sessions.service
○ ├─virtlxcd.service
○ ├─virtqemud.service
○ └─virtvboxd.service
```
