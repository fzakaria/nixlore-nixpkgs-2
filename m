From: "mohe2015" <mohe2015@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Fix Raspberry Pi 4B SD-Card Install Image
Date: Sun, 26 Jul 2020 16:49:16 +0000
Message-ID: <93824.c664012309@nixpkgs.nixlore.dev>
In-Reply-To: <93824@nixpkgs.nixlore.dev>
References: <93824@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/93824#issuecomment-664012309
X-GitHub-Login: mohe2015
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yeah, I think the problem is that running `chown root:root` without root permissions wouldn't work so you use fakeroot to fool mkfs.ext4 into thinking its a file owned by root so it can build the correct file system. But honestly I don't know how nix works and if I'm right.
