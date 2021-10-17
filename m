From: "roblabla" <roblabla@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linux: disable DEBUG_INFO_BTF by default
Date: Sun, 17 Oct 2021 00:12:15 +0000
Message-ID: <141284.c945025082@nixpkgs.nixlore.dev>
In-Reply-To: <141284@nixpkgs.nixlore.dev>
References: <141284@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/141284#issuecomment-945025082
X-GitHub-Login: roblabla
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Also, specifically for the ZFS problem, we should probably experiment with setting `DEBUG_INFO_BTF_MODULES = false` on kernels 5.11+. I believe most eBPF use-cases would be supported in this mode, and it may avoid generating large ZFS modules until they fix the bug on their end. Unfortunately, the flag doesn't exist on previous versions of the kernel, and the default kernel packaged in NixOS is 5.10 😞...

EDIT: Actually, the flag doesn't exist on previous versions because module BTF support doesn't exist in 5.10 and below. Given that large zfs also happens on 5.10, I guess the flag wouldn't actually help.
