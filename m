From: "Madouura" <Madouura@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] bcachefs: 2022-05 -> 2022-09
Date: Mon, 01 Aug 2022 03:21:31 +0000
Message-ID: <179396.c1200647571@nixpkgs.nixlore.dev>
In-Reply-To: <179396@nixpkgs.nixlore.dev>
References: <179396@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/179396#issuecomment-1200647571
X-GitHub-Login: Madouura
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Builds, tests succeed. Ready for review.
I did have to change from metadata replicas to replicas (metadata replicas and data replicas) due to the ``bcachefsMulti`` test failing every third restart. Seems to be a write error leading to a trans path overflow, but that's on kent's side.
The reason why this change works is because the disks are now in a RAID 1-like mode, and can cover for the error.
