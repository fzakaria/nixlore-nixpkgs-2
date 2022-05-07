From: "illustris" <illustris@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: proxmox-image fails to build with qemu 7.0
Date: Sat, 07 May 2022 20:39:07 +0000
Message-ID: <171989.c1120285872@nixpkgs.nixlore.dev>
In-Reply-To: <171989@nixpkgs.nixlore.dev>
References: <171989@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/171989#issuecomment-1120285872
X-GitHub-Login: illustris
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/qemu/qemu/commit/826cc32423d

This is what's causing the issue. I tried the easy solution of just passing `NULL` for `io_poll_ready` in both `aio_set_fd_handler` calls added by the patch. The qemu build succeeds, but the qemu process segfaults when building the VMA. I'll have to take a proper look at this tomorrow.
