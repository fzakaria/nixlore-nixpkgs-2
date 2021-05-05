From: "samueldr" <samueldr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sd_image_raspberrypi4: Remove, as planned initially
Date: Wed, 05 May 2021 22:22:14 +0000
Message-ID: <121834.c833088195@nixpkgs.nixlore.dev>
In-Reply-To: <121834@nixpkgs.nixlore.dev>
References: <121834@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/121834#issuecomment-833088195
X-GitHub-Login: samueldr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The Raspberry Pi foundation kernel is required for interacting with "the hardware ecosystem", e.g. hats, gpio things and similar. This is because they're following their own conventions, which are not the same for mainline. There may be other specific use cases that requires the vendor kernel. In these cases, the user is free to switch to it in their configuration.

The nice thing is that we don't need to ship a board-specific image anymore. The generic image is enough to allow end-users to get a foothold on their Raspberry Pi 4.

#121720 is only needed for USB in stage-1, but at neither depends on the other. Merging this before the other just means nothing changes about that.
