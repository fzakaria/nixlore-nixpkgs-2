From: "samueldr" <samueldr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] millipixels: init at 0.22.0
Date: Thu, 28 Dec 2023 04:54:52 +0000
Message-ID: <241324.c1870821435@nixpkgs.nixlore.dev>
In-Reply-To: <241324@nixpkgs.nixlore.dev>
References: <241324@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/241324#issuecomment-1870821435
X-GitHub-Login: samueldr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(Sorry for necrobumping, found this while searching for something else, and you might want to know.)

> Additionally, millipixels requires a kernel built with CMA_SIZE_MBYTES = "320" (instead of NixOS' default value of 32) but I don't know whether this requirement can be declared in this package.

You can use the kernel cmdline param `cma=xyzM` to set it without having to rebuild. Though We should move to [CMA_SIZE_SEL_PERCENTAGE](https://cateee.net/lkddb/web-lkddb/CMA_SIZE_SEL_PERCENTAGE.html) set to 50, I guess. Anyway "reserved" CMA RAM is not wasted, it will be used last.

Refs:

 - https://github.com/torvalds/linux/blob/856deb866d16e29bd65952e0289066f6078af773/kernel/dma/contiguous.c#L35-L44
 - [no citation for "it will be used last"]
