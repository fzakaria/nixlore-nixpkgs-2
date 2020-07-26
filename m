From: "blitz" <blitz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Fix Raspberry Pi 4B SD-Card Install Image
Date: Sun, 26 Jul 2020 16:46:56 +0000
Message-ID: <93824.c664012038@nixpkgs.nixlore.dev>
In-Reply-To: <93824@nixpkgs.nixlore.dev>
References: <93824@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/93824#issuecomment-664012038
X-GitHub-Login: blitz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> For me it worked by building with qemu 5.1.0-rc1 and normally using fakeroot. At least sudo worked and I couldn't find something nonworking.

Ah, because fakeroot makes `stat` etc return uid 0 for files owned by the current user (nixbld) these end up being owned by root in the generated image. It feels a bit accidental. :)
