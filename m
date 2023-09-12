From: "YellowOnion" <YellowOnion@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] bcachefs: 2023-06-28 -> 2023-09-12
Date: Tue, 12 Sep 2023 03:40:41 +0000
Message-ID: <252348.c1714914841@nixpkgs.nixlore.dev>
In-Reply-To: <252348@nixpkgs.nixlore.dev>
References: <252348@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/252348#issuecomment-1714914841
X-GitHub-Login: YellowOnion
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit


> That is directly related I believe, since bcachefs used crc32 by default. I'll investigate it.

bcachefs is smart and uses crc32c for plaintext blocks, but if encryption is enabled it skips over the CRC's because it's redundant with authentication codes like poly1305, so I'm somewhat skeptical it's explicit crc32c, but it could be one of the others, though crc32c might be used for superblocks or something else irrespective of encryption.
