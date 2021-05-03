From: "samueldr" <samueldr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Allow swap size and partition UUIDs to be specified in make-disk-image
Date: Mon, 03 May 2021 19:23:30 +0000
Message-ID: <121532.c831477983@nixpkgs.nixlore.dev>
In-Reply-To: <121532@nixpkgs.nixlore.dev>
References: <121532@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/121532#issuecomment-831477983
X-GitHub-Login: samueldr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> but maybe changes should be made iterative (like in this PR).

*If* the abstractions given were okay, it would be the approach I would prefer.

Though the abstractions already were wrong, and only partially fixed in the recent auto-sizing. The main issue being that there is a lack of distinction between the *partition* (filesystem image) and the *disk image*. There is also a lack of separation of issues with the boot scheme and the partition scheme.

An example of how it matters:

 - Using `diskSize` determines the *overall* disk size.
 - With a scheme where there is only the main partition, this *generally* means that the disk size is the filesystem size.
 - With a scheme where there is a boot partition (`"gpt"` or `"hybrid"` [or `"legacy+gpt"`!!]) the fileSystem size is approximately `diskSize - bootSize`.

This means that changing the boot scheme changes the filesystem size, which could result in surprises in hand-crafted "tight" images.

Then when comes automatic size, this is flipped on its head, and the filesystem change is static! This means that if the *total* disk image size matters, it may fail in unexpected manners.

This is my main issue with `make-disk-image`, the implementation details are as it is, not great, but details. The interface is wrong at a fundamental level.
