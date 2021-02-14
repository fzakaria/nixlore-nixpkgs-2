From: "xaverdh" <xaverdh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] systemd: stop reading from /etc/systemd-mutable
Date: Sun, 14 Feb 2021 08:15:20 +0000
Message-ID: <112891.c778744084@nixpkgs.nixlore.dev>
In-Reply-To: <112891@nixpkgs.nixlore.dev>
References: <112891@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/112891#issuecomment-778744084
X-GitHub-Login: xaverdh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

So while making `/etc/systemd/system` writable seems like an "easy" route to go, I want to raise the concern, that this *might* block the route to making `/etc` readonly (actually does it / will systemd follow symlinks, when looking for unit files?). I think viewed from that angle using something below `/var` is the better approach.

I recently rewrote the `setup-etc` and `update-users-groups` perl scripts in rust, so I know there is a lot of complexity there, which could be significantly reduced by a read only `/etc`, which just gets symlinked in place (and mutable things moved below `/var`).
