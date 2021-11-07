From: "c0deaddict" <c0deaddict@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] hpe-ltfs: fix build
Date: Sun, 07 Nov 2021 17:25:50 +0000
Message-ID: <144855.c962649633@nixpkgs.nixlore.dev>
In-Reply-To: <144855@nixpkgs.nixlore.dev>
References: <144855@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/144855#issuecomment-962649633
X-GitHub-Login: c0deaddict
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Confirmed builds, nixos x86_64.
> 
> Wonder if it would be better to switch it to an apple-only definition to make it easier for someone who _does_ want to try enabling this for darwin.

If someone wants to build this for darwin the patch can be extended to also remove the sysctl calls. Afaik the sysctl calls are only used to determine the kernel version. That can be mocked, or replaced by a proper kernel version check. Or maybe the sys/sysctl header file _is_ present on darwin?
