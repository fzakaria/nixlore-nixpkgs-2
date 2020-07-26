From: "blitz" <blitz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Fix Raspberry Pi 4B SD-Card Install Image
Date: Sun, 26 Jul 2020 16:44:26 +0000
Message-ID: <93824.c664011768@nixpkgs.nixlore.dev>
In-Reply-To: <93824@nixpkgs.nixlore.dev>
References: <93824@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/93824#issuecomment-664011768
X-GitHub-Login: blitz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@mohe2015 I'm not sure how we ever end up with sane uid/gids using `mkfs.ext4`:

In the build sandbox the nixbld user is 1000:100, but outside of the sandbox this is usually the uid/gid of the first user in the system. Hence we get the broken owners in the image.

Ideally, `mkfs.ext4` would support a uid mapping configuration, but unfortunately it doesn't. Manually doing `chown -R root:root` before packing it into the file system also doesn't work, because it ends up with lots of invalid argument errors.

I'm open to ideas...
