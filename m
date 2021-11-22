From: "mschwaig" <mschwaig@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] qemu, runInLinuxVM: fix KVM availability check
Date: Mon, 22 Nov 2021 11:53:20 +0000
Message-ID: <125948.c975443393@nixpkgs.nixlore.dev>
In-Reply-To: <125948@nixpkgs.nixlore.dev>
References: <125948@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/125948#issuecomment-975443393
X-GitHub-Login: mschwaig
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It looks like `runInLinuxVM` and `make-disk-image.nix` use `qemu-common.nix`. Probably not CPU-bound but still I think access to KVM could make a significant difference there for performance there and for NixOS tests. I don't think a smaller set of available instructions would matter.

Would switching to `qemu64` disable KVM acceleration or just reduce what instructions are accelerated/supported?

I am  not aware of another PR that changes the emulated CPU.

If it just reduces the set of accelerated or supported instructions, I can add a commit for that here and I think we should merge this PR. Otherwise I'm not sure how to proceed.
