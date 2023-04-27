From: "mped-oticon" <mped-oticon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/virtualisation/proxmox-image: fix SIGABRT during image generation
Date: Thu, 27 Apr 2023 07:08:34 +0000
Message-ID: <224282.c1524927651@nixpkgs.nixlore.dev>
In-Reply-To: <224282@nixpkgs.nixlore.dev>
References: <224282@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/224282#issuecomment-1524927651
X-GitHub-Login: mped-oticon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I also get the *errp assert on non-NixOS (and not on NIxOS), but this patch does not fix it for me.
It seems to me to be a memory initialization-issue in the vma tool itself -- which may be sensitive on the output path.

I'm currently trying to enable debug symbols, and using rr and valgrind.

This may also have been fixed in newer QEMU versions:
https://lists.gnu.org/archive/html/qemu-devel/2021-06/msg02495.html
Moving to qemu 7.2 and newer patch from proxmox may also fix it.
